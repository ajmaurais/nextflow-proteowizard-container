# FROM proteowizard/pwiz-skyline-i-agree-to-the-vendor-licenses:skyline_daily_25.1.1.270-67f3e15
# FROM pwiz-skyline-i-agree-to-the-vendor-licenses:imputation_special_build
FROM proteowizard/pwiz-skyline-i-agree-to-the-vendor-licenses:skyline_daily_25.0.9.97-ae4c997

RUN apt-get update && apt-get install -y gosu \
 && rm -rf /var/lib/apt/lists/*

ADD entrypoint.sh /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD []
