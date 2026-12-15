Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364262;
	b=t87ZxEmGEJaLrqucuLSdvIameMa8k9VYX5Lgr8EPAp61sbDhQHdHQtrqqhkzvNZeqjaS
	 XOOTAR1Jix2EqVm4Aj3NlXFaR7VSAL3aq3VLb9Csr5HCB5b4jOVv9cPimFPzsbnj03Wn0
	 udSZk2SUokOTvgE1Saa35v+9fqzg8t1uWHuK2HXDH0Z0MrDpz2HOaCzJglKvLJNtM0mp+
	 5YiKfL9YGvMz1Q9+ni5Oeeql56q5p+pxLosLrr+jpipmtKtS+eX/76KFY8tWrWnPLjlX9
	 a0jbd0GaLl4pOokAkazhN/Vd6fvJ3O+2C2ykIUPGhpJSu9WW35A0XyjcMvJYR9m3rjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364262;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=cETot2WGtcXvKnUsIGJA6C6BXkF9IjxiWPdafSMN4Oc=;
	b=bFc6e6UkMmJvrK8E+Vyb0ee14sE/0+Ax89QNxQ9sj0sH8YmHu8F1SKIzXlo8+RgtnIJq
	 85CUHxb1YPrPb55RxvM7mBfmHNUrC9oZQAPJRmyCmOz3a6AdeD1rJxTsEdo5ycZ9hM9Z4
	 ETaKc4xqeN8fboGnW175nWNbTLcdguNPlGmX5n8NtQBCy2mqCc46Fsy67h2qsheFCoANi
	 wfGIkNo8kyxkTe5rS/HmnhBn9sIeN/ZW7hxQjsQpnx4I9FIaTFEQnMehrLgsnLA66VflI
	 MEYjgJvr4VbbpnUbfYHN6xtpwSdZtUeP5ATpQ3ooIYVpTZMz6b67hKy7FvhedLq9aJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=eF1rEB9C;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6E4606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=eF1rEB9C
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso603519a91.1
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:51:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364261; x=1797969061;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cETot2WGtcXvKnUsIGJA6C6BXkF9IjxiWPdafSMN4Oc=;
        b=Sa7Eo6XU0NZ1MlW/hnXscYcv0QTcgk0LFkgzSMR0h3JaosmvwnYu9MHDGAzKLtKcrN
         7ZiHonfduFBaIB4pU3qz0a7kyrTBvbGE3h5vdnhAY/cAJlrdlE5AUe2ZYO3JSYh1QyJu
         XCK9LSI13WG3G98KhWR+hKTkW8Bt7FDw/RYZMZVevvcwafpGEvSKYN/TVz/j46ddaX5v
         QsfxHheEQeYSkNsOq1qLl0YqPNPL7sFBrxMJl5m0Ve+4iFpVKuC3219/xAV0IDcbjoiX
         wAYJJDg7EJFmoHkN57qethsIDnSstBFCRVvlB9XK8MJ+uvQzJ3ax+EpAUyv7ltRNnZXl
         vIfQ==
X-Forwarded-Encrypted: i=1; AL+hErETz7NMZw6wT8sqqcTo7XBTVyLdRTlRVocZTPu40OJRt9ZiNBAOt7P6XbWlgdvpD2IhnWDHZt1Xl7HX@vger.kernel.org
X-Gm-Message-State: AB4q+uGtozjHsNuw/0NUmh1wksLGn2wWi//NPqcGmnPXXAnIaRNgezxJ
	63vSRreC9G0pPSH5w7khzg4H+NRiyEkPfovdYbsuCRbJj4I0a+K/PXHDRkU/YT7blt17sHCfKzi
	ltVq10sM8TtK652GuCwEA9UwsQQo8DQjbbSXBuyg02LiSAdnF0FwY0joOjrCA7N0ATMdELz6v1E
	jNKKQoxLXLDzbCyYI6l2at4gTsvJgKAnGnYAWeOlTLwGGZbi+JaaBI2ykGktQm8mDeERBSAaAUa
	5xvhw1z5S7eTw==
X-Gm-Gg: AZFdTZft0tlK9HIKqPEngFTdJWFZSnM2XwiXNez11KZU1LcfouLSMngDQZJoHxJSXc5
	O0fjU4fYHXQOU3XxX7chC7u5CCdLoUqAGl9VL8N3Cl71IVEefDrFmIWK7nIuTFo9QVUPFVrqXq6
	FxnsWQj7Jj/tBgQj47+99XvjP+cOpPUHMXNX46Y3zn80MWsO8L4O4QnP9MFzS45BPZDcrGW+r12
	y2/0TXhxaZcHnkHkt4sT/gXhroC6sHo8H0zI2ElTBf5M50RmiIethubGtsi+DS+HP6K7/QiAx+z
	sIuC3ArlscfDe718wfK29lEJgX7MMdEfSDUDGiPpz4WP+CZEyhyS3zjMOkloYqa/VB9HaemDjFG
	EMghKcksThZBCmoh8MxiTxTwr2ntDyI4aLrg80RdszjKRthaXRcQr1BcAqdGpi/KjLLsn65G5PY
	kUpE+frUFVHLSpigLsaMDdFayQkTG68Q==
X-Received: by 2002:a17:90b:55c7:b0:3ac:4e18:237c with SMTP id 98e67ed59e1d1-3b945cf9c4emr596864a91.0.1797364260755;
        Tue, 15 Dec 2026 11:51:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b945e3c2dbsm112938a91.1.2026.12.15.11.51.00
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:51:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5581cc1d81so90827666b.3
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797364259; x=1797969059; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cETot2WGtcXvKnUsIGJA6C6BXkF9IjxiWPdafSMN4Oc=;
        b=eF1rEB9CwtBECQ6YlOult3FovuauCofs5EL1p9gBY6GnMjvhvyyz4t+i7Ne0GzMM/6
         ZvjIUX2qvjfP2qHbU8xmh/wzahnuaKo77jstdjVFHz5PsSvRKN5eapjms+YqSV2zSo2d
         ifJK9+PL4Aqvyx4AWZ+rSyt+1CX+QJqxWy0XI=
X-Forwarded-Encrypted: i=1; AL+hErG45soS4vNqNqyoBXHFPvOOvRGZEOOXMQYjELoKSg/w+DOYO/41OemwGIgoiK6AcIOOGULnMF8XcJ6P@vger.kernel.org
X-Received: by 2002:a17:907:1611:b0:c56:61ad:3f4f with SMTP id a640c23a62f3a-c566e22e977mr62030066b.7.1797364258804;
        Tue, 15 Dec 2026 11:50:58 -0800 (PST)
X-Received: by 2002:a17:907:1611:b0:c56:61ad:3f4f with SMTP id
 a640c23a62f3a-c566e22e977mr62027266b.7.1797364258353; Tue, 15 Dec 2026
 11:50:58 -0800 (PST)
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
 <20261109-uet-ib-core-v3-11-3e7e7ffed2e9@broadcom.com> <sashiko-outbox-206354@kernel.org>
 <CAMouMYLdU_5yphFCviPKUUieMDzo+ozVyAs+CJXTkh-0Zq0bYg@mail.gmail.com> <20261116110620.GG11319@unreal>
In-Reply-To: <20261116110620.GG11319@unreal>
From: Eric Davis <eric.davis@broadcom.com>
Date: Tue, 15 Dec 2026 11:50:30 -0800
X-Gm-Features: Aa3M54qT8g1YDcGTdCfYMBB0H65LwuWSh5rREqcpJQfSBo64-FA9PNCemDECT3E
Message-ID: <CAMouMYLBxdDRC4znpsirQFWRVubXvpr+sRa_30srC8Y+u-LQZQ@mail.gmail.com>
Subject: Re: [PATCH rdma-next v3 11/13] RDMA/core: extended memory registration
To: Leon Romanovsky <leon@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org, 
	Jason Gunthorpe <jgg@ziepe.ca>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000032b52f0662b17a71"

--00000000000032b52f0662b17a71
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 3:06=E2=80=AFAM Leon Romanovsky <leon@kernel.org> w=
rote:
> You are adding fields that should be NULL, there is no need to set them
> and sashiko is right there.

OK, v4 drops ib_mr_init_core_refs() and its callers.

While checking that every driver zeroes its ib_mr, I found that mthca
doesn't. mthca_get_dma_mr() and mthca_reg_user_mr() use kmalloc, and
ib_dereg_mr_user() already reads mr->dmah, which the write() REG_MR
never sets.

I'd like v4 to include a small prep patch switching those to kzalloc with a
Fixes tag, and documents in ib_device_ops that a returned ib_mr must be
zeroed. Let me know if you disagree. Note I have no way to test this driver=
.

Thanks,
- eric

--00000000000032b52f0662b17a71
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
Ldxf930IzIe8izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgniTC635+7IEPD8a4
yraPOTb5w6p3X1s7r7SDG5d6sDowGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE1MTk1MDU5WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAik8DLVy0MObYVz3qPHnPlgbgyQawTw/qNpIn8kQ7BwJ232D+vjbW
M3RporRysvnDy8guO1/v3kUB64MHbbdJy+6bDlnBqQdQ6H6cwNwSJqnrgclAfXP9lxPk10n0UZOd
3/+ARhP4+1+Vqec/M30cKnCNq9pD3F/TwnNTkPiHTy+lPlr0zII3HPNaEmPCGhaG5wc2Um7vRTqI
mkFvuw42jnziASK+2fYdoH2TiMOmTJ70Mr89rJ+1ze79TrVTVradEgtKu7UFpEFRNMBNo/HOrwKG
hntU93SfT42un/xClnudzBcoOdL+1BKB93pO+n/ugRROpH80yg1kYDz14WbvBw==
--00000000000032b52f0662b17a71--
