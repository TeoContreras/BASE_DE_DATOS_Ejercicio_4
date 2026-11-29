-- Ejercicio 4 - Tablas en 3FN pasadas a SQLite
-- Generado a partir de ejercicio_4_3FN.xlsx
-- Uso: sqlite3 ejercicio_4.db < ejercicio_4.sql

PRAGMA foreign_keys = ON;

-- Borrado en orden inverso para poder re-ejecutar el script
DROP TABLE IF EXISTS ped_prod;
DROP TABLE IF EXISTS cat_prod;
DROP TABLE IF EXISTS categoria;
DROP TABLE IF EXISTS producto;
DROP TABLE IF EXISTS pedido;
DROP TABLE IF EXISTS direccion_de_envio;
DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS transportista;

-- ===================== CREACION DE TABLAS =====================
CREATE TABLE transportista (
    id_transportista TEXT PRIMARY KEY,
    cuit TEXT UNIQUE,
    razon_social TEXT,
    telefono_de_atencion TEXT UNIQUE,
    nombre TEXT,
    validacion TEXT
);

CREATE TABLE cliente (
    id_cliente TEXT PRIMARY KEY,
    correo_electronic TEXT UNIQUE,
    contrasenia TEXT,
    nombre TEXT,
    edad INTEGER,
    dni INTEGER UNIQUE
);

CREATE TABLE direccion_de_envio (
    id_direccion_de_envio TEXT PRIMARY KEY,
    numero INTEGER,
    calle TEXT,
    departamento TEXT,
    ciudad TEXT,
    id_cliente TEXT NOT NULL UNIQUE,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE pedido (
    id_pedido TEXT PRIMARY KEY,
    tamanio_del_paquete TEXT,
    estado_actual_del_pedido TEXT,
    n_de_guia_del_envio_del_pedido TEXT,
    fecha_de_emision TEXT,
    hora_de_emision TEXT,
    n_de_orden_unico TEXT UNIQUE,
    id_transportista TEXT NOT NULL,
    id_direccion_de_envio TEXT NOT NULL UNIQUE,
    precio_de_envio INTEGER,
    FOREIGN KEY (id_transportista) REFERENCES transportista(id_transportista),
    FOREIGN KEY (id_direccion_de_envio) REFERENCES direccion_de_envio(id_direccion_de_envio)
);

CREATE TABLE producto (
    id_producto TEXT PRIMARY KEY,
    codigo_sku TEXT UNIQUE,
    nombre TEXT,
    descripcion_detallada TEXT,
    precio_unitario INTEGER,
    stock_actual_disponible INTEGER
);

CREATE TABLE categoria (
    id_categoria TEXT PRIMARY KEY,
    descripcion TEXT,
    nombre TEXT,
    posicion INTEGER,
    importancia TEXT,
    abarcamiento TEXT,
    id_categoria_padre TEXT,
    FOREIGN KEY (id_categoria_padre) REFERENCES categoria(id_categoria)
);

CREATE TABLE cat_prod (
    id_cat_prod TEXT PRIMARY KEY,
    id_categoria TEXT NOT NULL,
    id_producto TEXT NOT NULL,
    UNIQUE (id_categoria, id_producto),
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);

CREATE TABLE ped_prod (
    id_ped_prod TEXT PRIMARY KEY,
    id_pedido TEXT NOT NULL,
    id_producto TEXT NOT NULL,
    UNIQUE (id_pedido, id_producto),
    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);

-- ===================== CARGA DE DATOS =====================
INSERT INTO transportista (id_transportista, cuit, razon_social, telefono_de_atencion, nombre, validacion) VALUES
    ('TR001', '30-71234567-1', 'Transportes Cuyo Logística S.A.', '0800-555-0101', 'Cuyo Express', 'Validado'),
    ('TR002', '30-70987654-2', 'Logística Andina S.R.L.', '0800-555-0102', 'Andina Cargas', 'Validado'),
    ('TR003', '30-71456789-2', 'Envíos Rápidos del Sur S.A.', '0800-555-0103', 'Rápido Sur', 'Validado'),
    ('TR004', '30-70123988-8', 'Cargas del Litoral S.A.', '0800-555-0104', 'Litoral Cargas', 'Validado'),
    ('TR005', '30-71654321-4', 'Correo Federal Privado S.A.', '0800-555-0105', 'Federal Express', 'Pendiente');

INSERT INTO cliente (id_cliente, correo_electronic, contrasenia, nombre, edad, dni) VALUES
    ('CL001', 'sofia.ledesma@mail.com', 'bc23fef00d7d63210ecae996444fbf429f8900b62aec2355ddf8fd52407016cc', 'Sofía Ledesma', 29, 38456721),
    ('CL002', 'tomas.bravo@mail.com', '914b360a9c3f3826ccdf4f1929af690c3e64360a535b9a0041e3700cf3d99497', 'Tomás Bravo', 34, 33987456),
    ('CL003', 'valentina.rojas@mail.com', 'ec25de4f3057e94801aab8e38eab876f48831468389449a514f3cddea3f04747', 'Valentina Rojas', 41, 28123654),
    ('CL004', 'matias.cabrera@mail.com', '643e69a57690c5f526988d5607671baaaa9d5e930526b7a7268219b7e11cbfe7', 'Matías Cabrera', 25, 41789321),
    ('CL005', 'lucia.peralta@mail.com', 'f2483bdf5a153c61b04f7ad6b236014ce57ee0b4e88a8e167aebe1c3dbf53325', 'Lucía Peralta', 52, 20456987);

INSERT INTO direccion_de_envio (id_direccion_de_envio, numero, calle, departamento, ciudad, id_cliente) VALUES
    ('DE001', 1520, 'Av. San Martín', '4B', 'Mendoza', 'CL001'),
    ('DE002', 340, 'Calle Rodríguez Peña', NULL, 'Godoy Cruz', 'CL002'),
    ('DE003', 2210, 'Av. Bandera de los Andes', '12A', 'Guaymallén', 'CL003'),
    ('DE004', 87, 'Calle Laprida', NULL, 'Luján de Cuyo', 'CL004'),
    ('DE005', 905, 'Av. Hipólito Yrigoyen', '2C', 'Maipú', 'CL005');

INSERT INTO pedido (id_pedido, tamanio_del_paquete, estado_actual_del_pedido, n_de_guia_del_envio_del_pedido, fecha_de_emision, hora_de_emision, n_de_orden_unico, id_transportista, id_direccion_de_envio, precio_de_envio) VALUES
    ('PD001', 'Pequeño', 'Entregado', 'GU-77120451', '2026-10-20', '10:35', 'ORD-2026-0001', 'TR001', 'DE001', 3500),
    ('PD002', 'Mediano', 'Entregado', 'GU-77120462', '2026-10-27', '15:10', 'ORD-2026-0002', 'TR002', 'DE002', 4800),
    ('PD003', 'Pequeño', 'En camino', 'GU-77120473', '2026-11-06', '09:20', 'ORD-2026-0003', 'TR001', 'DE003', 3500),
    ('PD004', 'Grande', 'En camino', 'GU-77120484', '2026-11-08', '18:45', 'ORD-2026-0004', 'TR003', 'DE004', 9800),
    ('PD005', 'Mediano', 'Despachado', 'GU-77120495', '2026-11-10', '11:05', 'ORD-2026-0005', 'TR004', 'DE005', 4800);

INSERT INTO producto (id_producto, codigo_sku, nombre, descripcion_detallada, precio_unitario, stock_actual_disponible) VALUES
    ('PR001', 'AUR-BT-001', 'Auriculares Bluetooth', 'Auriculares inalámbricos con cancelación de ruido y 30 horas de batería', 45900, 120),
    ('PR002', 'TEC-MK-002', 'Teclado mecánico', 'Teclado mecánico retroiluminado con switches rojos, formato 60%', 62500, 45),
    ('PR003', 'MOU-IN-003', 'Mouse inalámbrico', 'Mouse ergonómico inalámbrico con sensor óptico de 1600 DPI', 18900, 300),
    ('PR004', 'MON-24-004', 'Monitor 24 pulgadas', 'Monitor LED Full HD de 24 pulgadas con panel IPS y 75 Hz', 189900, 18),
    ('PR005', 'MOC-NB-005', 'Mochila para notebook', 'Mochila impermeable con compartimento acolchado para notebook de hasta 15,6 pulgadas', 32500, 80);

INSERT INTO categoria (id_categoria, descripcion, nombre, posicion, importancia, abarcamiento, id_categoria_padre) VALUES
    ('CA001', 'Productos electrónicos y de informática', 'Tecnología', 1, 'Alta', 'Amplio', NULL),
    ('CA005', 'Complementos para el transporte y uso de equipos', 'Accesorios', 2, 'Baja', 'Medio', NULL),
    ('CA002', 'Dispositivos de audio para uso personal', 'Audio', 1, 'Media', 'Específico', 'CA001'),
    ('CA003', 'Dispositivos de entrada y control para computadoras', 'Periféricos', 2, 'Alta', 'Medio', 'CA001'),
    ('CA004', 'Pantallas para computadoras de escritorio', 'Monitores', 3, 'Media', 'Específico', 'CA001');

INSERT INTO cat_prod (id_cat_prod, id_categoria, id_producto) VALUES
    ('CP001', 'CA002', 'PR001'),
    ('CP002', 'CA003', 'PR002'),
    ('CP003', 'CA003', 'PR003'),
    ('CP004', 'CA004', 'PR004'),
    ('CP005', 'CA005', 'PR005');

INSERT INTO ped_prod (id_ped_prod, id_pedido, id_producto) VALUES
    ('PP001', 'PD001', 'PR001'),
    ('PP002', 'PD002', 'PR002'),
    ('PP003', 'PD003', 'PR003'),
    ('PP004', 'PD004', 'PR004'),
    ('PP005', 'PD005', 'PR005');
