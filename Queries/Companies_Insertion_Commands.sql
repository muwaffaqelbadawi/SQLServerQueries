

DECLARE @CountryId INT;

SELECT @CountryId = Id
FROM [dbo].[Countries]
WHERE CountryCode = 'SA';



DECLARE @CityId INT;

SELECT @CityId = Id
FROM [dbo].[Cities]
WHERE CityCode = 'MED';



INSERT INTO [dbo].[Companies]
(
    CompanyCode,
    CompanyName,
    LegalName,
    CreatedAt,
    CountryId,
    CityId,
    CompanyAddress,
    Phone,
    Email,
    Website,
    TaxNumber,
    SortOrder,
    IsActive
)
VALUES
(
    'SFTech',
    'Sirag Future Technology LLC',
    'Sirag Future Technology Company Limited Liability',
    SYSUTCDATETIME(),
    @CountryId,
    @CityId,
    'Main Office - Al-Madinah Al-Munawwarah',
    '+966500000000',
    'info@sftech.com',
    'https://sftech.com',
    '300000000000003',
    1,
    1
);







/*

-- Sftech

UPDATE [dbo].[Companies]
SET
    CompanyCode = 'SFTech',
    LegalName = 'Sirag Future Technology LLC',
    CreatedAt = SYSUTCDATETIME(),
    CountryId = @CountryId,
    CityId = @CityId,
    CompanyAddress = 'Main Office - Al-Madinah Al-Munawwarah',
    Phone = '+966500000000',
    Email = 'info@sftech.com',
    Website = 'https://sftech.com',
    TaxNumber = '300000000000003',
    SortOrder = 1,
    IsActive = 1
WHERE CompanyName = 'Sirag Future Technology';

*/
