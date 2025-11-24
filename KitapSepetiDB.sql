-- CREATE DATABASE KitapSepetiDB;
--USE KitapSepetiDB;

CREATE TABLE dbo.Musteri (
    MusteriID INT PRIMARY KEY,
    MusteriAdi NVARCHAR(50) NOT NULL,
    MusteriSoyadi NVARCHAR(50) NOT NULL,
    MusteriTel1 NVARCHAR(15),
    MusteriTel2 NVARCHAR(15),
    MusteriAdres NVARCHAR(255)
);

CREATE TABLE dbo.KargoFirma (
    KargoFirmaID INT PRIMARY KEY,
    KargoFirmaAdi NVARCHAR(50) NOT NULL,
    KargoTakipNo NVARCHAR(50) 
);
CREATE TABLE dbo.Kitaplar (
    KitapID INT PRIMARY KEY,
    KitapAdi NVARCHAR(100) NOT NULL,
    YazarAdi NVARCHAR(100) NOT NULL,
    Kategori NVARCHAR(50),
    BirimFiyat FLOAT NOT NULL,
    Adet INT 
);
CREATE TABLE dbo.Siparis (
    SiparisID INT PRIMARY KEY,
    SiparisTarihi DATE NOT NULL,
    Odeme NVARCHAR(50),
    ToplamTutar FLOAT,
    KampanyaKodu NVARCHAR(50),
    KampanyaIndirim FLOAT,
    YorumMetni NVARCHAR(255),
    YorumPuani INT,

    MusteriID INT NOT NULL,
    KargoFirmaID INT,
    KitapID INT NOT NULL,

    FOREIGN KEY (MusteriID) REFERENCES dbo.Musteri(MusteriID),
    FOREIGN KEY (KargoFirmaID) REFERENCES dbo.KargoFirma(KargoFirmaID),
    FOREIGN KEY (KitapID) REFERENCES dbo.Kitaplar(KitapID)
);