# pygeoapi + xarray/NetCDF backends
FROM geopython/pygeoapi:latest

# Add the libraries needed by the xarray coverage provider
RUN pip install --no-cache-dir \
    xarray \
    netCDF4 \
    h5netcdf \
    dask

