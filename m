Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363888;
	b=GLDgzeKA6BzVpKC9b/kblfsQ4k1zqIsCF6GPERWRWNbns4sKPdkNjvpioS+9zCWuJCsZ
	 DeKyLcaLy5k0N2kcqLdRmV83HIcS31HGH3zj1XDoayeZX8zHo0iZx/snQ4N1T7nQ+dRKn
	 3d+rg1Y1Szu8cbhh/ufVl7FmRi7iou2DuXKQriAtWr2wf2HI/fp3RZ8OTHpP+5HjzPa2s
	 wsokiQxU/rBv9sSYkrvnq/2npIUI/7UeExFH7QZdA9l+2IpOuDVB+5g3EuFRa2xKC2wH8
	 Exr/f8ULvat/nH2DD6QCPSFhLrs6eLmY2kQPU8cjW0hZuvgwBDKJQGEFsTTCuOVtQ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363888;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=PkWao2NHfSfWBdUgjtld5xt5g7idBDK1wgeYqFkGosg=;
	b=E/dp0gPBsOls0hBe4x2TDHLeetHO2pvhJV99MpMoKGARr6COZGXuG+PmRsNfQSyYTvDH
	 IhTNnWHbon1FXNpMJuqG7ATkrDvthDJLn5HDweNDSk5qOvbyJcq4rLxWc3Avhw0NIdXwp
	 PfxZRD8s7KL13TYEQ/TMunWqLT22eMvCbt2c4T6IKJ/BhYgYUIlqjIRI4XC1x7p4cAhGG
	 56TS/j1/Z6k6Y/uyAwtqDVLy7PizwQlH+4pA1lro0GfywFHpFY+4PlERvROcBYO9mgF2I
	 BShQ5pMD1GrqyxXIgOrkrSinolizQQfLhNxRD/Vx1Fgp+8mj0nn4jXG0cdElfVQSt1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=drhdVhNf;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC236606A33C
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC236606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=drhdVhNf
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b4c2da74c0so12016987b3.1
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:44:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363887; x=1797968687;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PkWao2NHfSfWBdUgjtld5xt5g7idBDK1wgeYqFkGosg=;
        b=C4p1oJIBxf6QEI0gDWsEdGgprOLacIpUxLJn7A8NxtEfHwKUHsOEJtQBKuYCHEJIca
         KHwFtFQpWT1JatEr0zhAn0VwUrsJy4WxtI9EO9lrvGSED1az7WKjef/wPbGUYylq1Adn
         zI/IuDscYnI1n0Lb/dXXFZ8GDvmgb3XBr84pGDV4ML8Thz8enO+Z6OEMmEOA+3QmGlCg
         tRdo/sAvW75Jnb+LhRygcl3Ar3IvbaJ0LnaeWCM2RUynT9Xwdb0x3AgXsdCPuDOsj4nb
         9btgaNlDNIJyPNUyHdu6EmD2N5h+7Q+TI2cJtB095aRY0FBLPKF2O0ySk42vR4YyeMhz
         6DeA==
X-Forwarded-Encrypted: i=1; AL+hErGc4DwOspFleUzh7oeBNSEEsuYUKaTu0nKv6ifJ2QAjSEDPoutCHrBA3XY5EY33wsd2XMVMp1YKniaw@vger.kernel.org
X-Gm-Message-State: AB4q+uHQLQqveOShIZD6LX9I83QtGDsw6lxZ3XSIwCw/3QGbsPUgC+bu
	h3/LrkM9QNNXZBEzydiVfQX2tqo4NurVpBlXVT2zc0xS17GYPJBdtIi1ZfWnqcnBqcjueyU9gaT
	JbEcRTx4qH1NMp8NW9i+66Cds5vWmaKLn+OLmZDEB4aqczj7bAMgbXy86jW+FMRbswhhBn86bWu
	TFVMXXhEaM2b3eMJIdn3GAkvQAaweHGBykGad5NinNX/FbxQsRHbycFxOIJ6akl42EW2FjQk4H/
	sDCLCguPs+HmA==
X-Gm-Gg: AZFdTZejCVLXxtfDj7QeRpboiBgvror5mXvCGNV9OiHflMdEpRt/FQH2fGCy3p4hOCM
	aqWIWZi9sT5J74SNJ+hDQaEAC3DHemwipawmXTamlbqmjFXQuzkPbkbXLGFW+TjolAhnDCmRAO0
	0CkGxMXR1JJ/rPGQjGiwYqdr92lVRa8SQOc6BatqNZmEBK03pFJ+IR/QplnBQi+bZYxnMJR2DTN
	Y0oU/3NKeEK9JqFG//7VooVxt77gNA565ii++CTuvWD3rUJftYKovh3Kugxd9EGJsGW8Nn82lGC
	qXRcsA6Hz0aDQsY0VNL90i7WVTYEWCmV/+9qqn8pKbNVKiwipgYjpxcAkUQCAMQI+fEEAdc1jGM
	KzntURukoCfwjW206Dz/uk7YiKoWnEIPgcCjEKkl9HCYZnCd+CR6kOAulFf1PI1CvOBPQZDwu8f
	dGRK1zb9dg0fEFP7TD7R4nMDZEJ6eWdExr
X-Received: by 2002:a05:690e:4510:10b0:680:95b0:4c89 with SMTP id 956f58d0204a3-680a442ce0cmr34552d50.42.1797363886568;
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680953819besm77605d50.23.2026.12.15.11.44.46
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:44:46 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5596c1c291so106517966b.2
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797363885; x=1797968685; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkWao2NHfSfWBdUgjtld5xt5g7idBDK1wgeYqFkGosg=;
        b=drhdVhNfQKM5F+3Y0r0AjwMNC9xPIa+9G4ZKji/TV6llzybqp99PVSa079gDZeuVqx
         ahun36kT0W5Heve+B/5KM47hoHHiqf/ClJ3VA1hNhOQMAn309KoKJpm/YCvsd2S1xjAD
         D3WGXX9mh1/tcvmqEu06MYiHytU2WlKz6eot0=
X-Forwarded-Encrypted: i=1; AL+hErFfoTgiIHajbPOg3R4O+Gtr4kOTm79ZeipQOZvKNlfVaSm6Vr53XYfW0NUzV6ld0JyPXxZSkRdTq18Z@vger.kernel.org
X-Received: by 2002:a17:907:94ce:b0:c42:82ac:b6a9 with SMTP id a640c23a62f3a-c566e63267amr53661066b.29.1797363884932;
        Tue, 15 Dec 2026 11:44:44 -0800 (PST)
X-Received: by 2002:a17:907:94ce:b0:c42:82ac:b6a9 with SMTP id
 a640c23a62f3a-c566e63267amr53659266b.29.1797363884463; Tue, 15 Dec 2026
 11:44:44 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-uet-ib-core-v3-0-3e7e7ffed2e9@broadcom.com>
 <20261109-uet-ib-core-v3-9-3e7e7ffed2e9@broadcom.com> <20261116145357.GF34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
In-Reply-To: <20261116145357.GF34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
From: Eric Davis <eric.davis@broadcom.com>
Date: Tue, 15 Dec 2026 11:44:16 -0800
X-Gm-Features: Aa3M54o53iOLq5FGV6EGl-P4qGR4z2o2Lm8tUMVd8lnVWXdabw16eCQNmAyaTWU
Message-ID: <CAMouMYKPbbPQcT=5xCUgThsEqXPJR2drFz54eq5GF4fsmzYfCQ@mail.gmail.com>
Subject: Re: [PATCH rdma-next v3 09/13] RDMA/core: create a queue pair ready
 to send
To: Michael Margolin <mrgolin@amazon.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000e8eae00662b163da"

--000000000000e8eae00662b163da
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 6:54=E2=80=AFAM Michael Margolin <mrgolin@amazon.co=
m> wrote:
> Since this gates both the create attributes and every later modify, anoth=
er RU implementation
> can't add an attribute it needs without changing core. Q_Key and RNR retr=
y are examples for SRD.
> Would it work to have the mask list everything that could make sense for =
RU, and let each driver
> refuse what it doesn't support?

Yes. v4 adds IB_QP_QKEY, IB_QP_SQ_PSN and IB_QP_RNR_RETRY to the RU
mask, which is what EFA's modify takes today. Core still refuses the
connected only attributes (AV, dest QPN, etc.), and the driver refuses
anything else it doesn't support.

> Could creating ready to send be driven by the attribute rather than the Q=
P type, both in
> create_qp_attr_set() and in the RTS step after create? UD and other conne=
ctionless QPs don't need
> INIT/RTR to negotiate anything either. A driver that supports it for a ty=
pe would accept it, and
> others would refuse it.

Yes, v4 does that. The type test goes away and the RTS step runs when
the attribute is given. The modify checks still run for the QP type, and
the driver refuses it if it doesn't support it.

Thanks,
- eric

--000000000000e8eae00662b163da
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
THSLCC9N61nO6/woOMp7U0lttATSMIeibGPNnU8AizWyI5DxXKkIG5jv1EosjdJwBsJ8ZntvpfIx
+KplEkYfqN7Sy+7LOzXXkl5KhTkDELRuftv+sahPNzVHW1cJgj0HjMb1sCrFjzcAuO27JA4geQXW
cl+gyZDv53xtHnMSNmIoqDEINo4yoSHYPGK+cTtGC4K9a6yCXdP2zyLkkSQtZ+hEUOru4dQ1gIZf
4bWVHOILQGaMbqVAVA1OrjpUNGktgz0CAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
ZXJpYy5kYXZpc0Bicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFIjgxJwMJZ5pkTAB1796PUvJ+W7DMA0GCSqG
SIb3DQEBCwUAA4ICAQCM/INVouXcD/gHdJNCPtF31BpLUwHGTj4BlO4083w8xuxt0iSjyb0EKv7S
LBz29Dw9scSTMRS/sY9dotjJ03vVvzceiGB4FbMIZNSKHTy1PTNu0oZR7TwhBEEZHC4RtST9S2hU
MvDagOAWRM/56PG6FH2i7dnhwtcnsBX8CMeVJQc6SB21LuxJVqgULli/kbrkr1DBVMh2f7oCFHVu
0VgtvRtACeQVi7ny8wspKNV/WXN2IqT06c0vtUmFUPkidlgGxMzYCfQXbXcE3YvA7+xYqmCY0zdQ
f/ira3VJoAytznhfRSBRV4gmlChdSg8yoaM6LHNE7igDDqhVFT2QCqkRkIcPOCQYxNE4kViiDKKo
3VFnREnYmLzRbJkdGY4X3m+N7HOU8R99Zeatx6hN02eJQH1vZ1J9cH4SqxuqDxKi05n3SGE7J4Wc
oNsgfaIDL28JX+2JBG+gKr/vvjocja5y9G43gvIOs9yEzGBt91FCuuwPedXIIREUcqJtq6+MOvAq
ZMEsct9jQXibihTD7z9wLTIkXqOHumCc6f53zhsQCRofr8m7Tm0YrckGCHd0BowU12A6oVax5xEQ
6j1hyszkhFPrlLKAlaFU7VuIwlcjKvN9XYrmOfXfTnYoVV6f1IDwhgbtJNlKnJksqoCzfsbAVd0e
usA704DOznTCfAYJqjGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDFfq
Ldxf930IzIe8izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQghHvjD4VPZlYWiSqm
yuBFx0BhUS3hHc+r45h7dA87jlgwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE1MTk0NDQ1WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAo+MwX2+uEde2pBbJgGyAPK667iMWNXbXT77/t7vTPkNgzeE7VhZd
awNevaskvL4QRWaHm/CDSFQuGQrFbOIQXym0CGzgoxMYTsVd6mVAAnd6NhEgJTqKt0Put+0opQEU
1ly+1gEUTKa0IjLhjFvczt2Trcu5SN5QfgQ32pBVkDIwJ3Vq60LO5WhIwTBQOJ+b4H7oOm4tRYKz
1/VT9iHYmLjMHq0TaA8V57RUyNq2dyHI3EcBNcRuxG30ndYLBXeOpxMzhnImuxgXAq7BFbToshjd
vWgsuv7EpcT/YEl8UqJX/c67rmQuKyh0DPvqrwB6m0+Q1G7DXjX9Hm5SLPFTjg==
--000000000000e8eae00662b163da--
