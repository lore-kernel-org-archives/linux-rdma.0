Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365308;
	b=Mw9Ud7rCFGFUg4y+iJbKEIAt4K8agWNHGWu5+aJp5iwYobllI0FGUb9n1SohOidJ6X01
	 Iud9iy91Z5G0M0+ssaloaphJCuRxuePz5K0EteFsak/RHnq5462f78jo5qdryTNVLZJAS
	 6i2GeRyb7rOrVJ22FpTlChh3p5cVPhlE034aveounccdYHUfEmr+xOhO0keV+UccgasmD
	 p7SYmNeNuN4SJ6U+1QOVGTnO59PbSFNHx44W7o0TDbOXQJMymgTVByM/gB+zJ+5pztE2Q
	 86u23X8zktzBRYgO7lc2L4MMrfx+9AmJdkDw85LNZFM57H6/0KyEjYjbVnTFDqaT7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365308;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=sQYHRMvez4I/8dK5E+kqCkEHs59MZ7H2AW2a9WDmxCg=;
	b=hELnv81KPvHZminLwLsJpksKWPDU7Y6xb1ijDWXZik1ttFzgX3JS5eFh8O5ns9iWJJm1
	 ovqyVeejKkxn/KG23eAQas5GEHgNgQJGcfHCLEFzYYkrSrbfh265OWpfkOhocBBNbD8wp
	 ceXz8VN/Y3yiGejVEyKg7VT8tW30igrGcdZM5Dm25t8CijK5qwauZpIvL9s8eJx+p50s3
	 1S7YlHyVwwzwFG+fK4X9cXlrRiBriTguqXDD+X9SSIKup86TYFGVtEK7TYRuc+GpXMlIg
	 ZMv3Hg0wIFJsn4KZdieM+Yw/SstknZItdzpwqm6wEoa6QHP3i9OoU8Wzesxwqs+mFQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LOnRhYxj;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2701F606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 20:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2701F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LOnRhYxj
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so673036b3a.0
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 12:08:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365307; x=1797970107;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQYHRMvez4I/8dK5E+kqCkEHs59MZ7H2AW2a9WDmxCg=;
        b=e/seoQ+gKiidbp0reCL0XFbK2Kapl87uuy58nOL1T0O33eCeJ0zoCWNqFtGsmz9M7u
         tlBn3C3Lkd4ay1b8vVFAEArFAqyYB7s1vUnVpPYjz4QqtC/c61d0W2blXFwlcLU23G8g
         wYQVWzYiUn3zRJNpF3Ee7X1tqZObRnZV6Hj8rDCqkh2mfIwJa0oOmZqEev55UNkHH8Se
         rOu/4PYwgNH8HTOQGDTe/35qAoPwtqcxY1B/N/5TY1Xxeb0xnTMYlblR1iJXVDSaGuGj
         OPZLz8YVdHjWYEsJetgUs2LHkbJ1CyyHffIuiU4VBK6QBYBuqAcV567Yzt9NQDnkuqls
         ncBg==
X-Forwarded-Encrypted: i=1; AL+hErFDspOiGxgTDyET3c3asA9lvYmTfgFph8krDBidvug7eL4iXk/sJLtovpEiqWc/Ti7VqYoaaUOrAQK5@vger.kernel.org
X-Gm-Message-State: AB4q+uFie8sgIR8ypwVlakvSg/e24MTrHGkD2WzbAN7RxChAeqxwx/Zj
	EEHswgIPTYPPewtsXVbTWdM8SmnWVrkZjcVhdDoroRe2HtQztfozcgJk6l0GpJv/Wp41MTxclmw
	aCxIaHBeboqD2l/EEb5owLi3TNrFkHZVm4bWmv2d2tGuaShgqs86zDrgmtRuNh01M7KUgP6M6yK
	HhSYwQenyOv5I/Rz51vcg3wasQL8ahOcROCt9olAz09TeaE09NPdy3XnQERk5HG0Mk5ZpWqf2nr
	i5cUGqhsnqvCA==
X-Gm-Gg: AZFdTZdrBUetTUSqlApb45BJeAUtK9/p+JQBqHzZXUyQyNATWp46NNkdw5Ex6vH2RQ7
	WnIoN7JE04cf59GdYQ0uDKLrf3s9mfhGOyzW8O4PRh23dcLFDMUN5EkILStUoIUd5OcDNggObd7
	6twd1uZvO/bfS31VT5YKL34PgI1zA3vvHb6BYAI45u80VMx32YOCjE50BWCPQfL3yBvK1J2m8BX
	94E6QiIU3w3rlla1h5bE1T2oatAFCl6dmdYKfSYBUA5PbQ7z4CVM20GPPrmoboA9AOkPNdN49Xo
	ImPXkeZzg3rbBThPOxcmCYGf+jllYd4P/F0wyY/P+2MCfGQMbAFnAPbLJjm8ufntCj+If8pfJPo
	zFRdaTV8xLdJ+CnOIryh30iyYIrcw2jWUfDSIZveKia8uWPW78T3iU70OegEQuwqDJfCV7R2f1l
	YefBEbBBYEsDFrievK4CDf95rSrHvJtQ==
X-Received: by 2002:a17:90b:4cca:b0:3b8:b7ac:c945 with SMTP id 98e67ed59e1d1-3b9460779bcmr411508a91.62.1797365307243;
        Tue, 15 Dec 2026 12:08:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8ef76d35ae4sm75727b3a.1.2026.12.15.12.08.26
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:08:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5269b18f50so129407266b.3
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 12:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797365305; x=1797970105; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQYHRMvez4I/8dK5E+kqCkEHs59MZ7H2AW2a9WDmxCg=;
        b=LOnRhYxjQ0fPCPbJ7WjjY+R29xod2F5aHqpakJRY4XD/EsgC/GSlrBTz01YfmIGAZ6
         nGpf5ZY3qrDmkY1joPeWtHyPRoAK6QONh+llpYnSjIf9iq6fqbfdc0YEt29FwCwrfAbl
         YKn+wX2QQrA6oX/WwHge72QTqDxnNFYcWIwVk=
X-Forwarded-Encrypted: i=1; AL+hErES52jI6WHdhgYDHwQn7D5I+h47rvoUGeAl6CzCIKlxDbNcMHVql3+br+SF+JJzG6w89FrD5jgzSNq9@vger.kernel.org
X-Received: by 2002:a17:907:3f1b:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c566e627e8emr61343366b.48.1797365304819;
        Tue, 15 Dec 2026 12:08:24 -0800 (PST)
X-Received: by 2002:a17:907:3f1b:b0:c55:45b4:e7b4 with SMTP id
 a640c23a62f3a-c566e627e8emr61340466b.48.1797365304156; Tue, 15 Dec 2026
 12:08:24 -0800 (PST)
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
 <20261109-uet-ib-core-v3-5-3e7e7ffed2e9@broadcom.com> <20261116144604.GD34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
In-Reply-To: <20261116144604.GD34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
From: Eric Davis <eric.davis@broadcom.com>
Date: Tue, 15 Dec 2026 12:07:56 -0800
X-Gm-Features: Aa3M54q7E7_ETMyvgGt3CEcxUAutCQE1mBJmXdqfzV0hJjUTX6Qp6SLd-HqxQEE
Message-ID: <CAMouMYLdic3ZLWR4zoNMGVOPYjGnzc-skta0EQu=N-JuwrWxiA@mail.gmail.com>
Subject: Re: [PATCH rdma-next v3 05/13] RDMA/core: extended address handle attributes
To: Michael Margolin <mrgolin@amazon.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000008e40580662b1b8c0"

--0000000000008e40580662b1b8c0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 6:46=E2=80=AFAM Michael Margolin <mrgolin@amazon.co=
m> wrote:
> > +     if (uah.remote_qpn & IB_UVERBS_QPN_UET_RESERVED_MASK)
> > +             return -EINVAL;
>
> This check seems to belong to the specific driver.

Agreed. The UET spec says the provider kernel driver validates the QPN
anyway. In v4 all the UET QPN layout checks move out of core and into
the driver (AH create, address table insert, and QP create).

> Since AH create has no ioctl method yet, would it work to add a general U=
VERBS_METHOD_AH_CREATE,
> with the remote QPN as an optional attribute? That would work for any dev=
ice, keep the QPN
> optional, and leave room for other per-AH attributes without a new struct=
.

Yes. It was never meant to be UET only, so v4 replaces AH_EX_CREATE
with a generic UVERBS_METHOD_AH_CREATE. The plain AH attributes are
mandatory and the remote QPN is an optional attribute. A device without
RU refuses the QPN.

> With the remote QPN in the AH, a sender needs an AH per (address, QP) pai=
r. That's N peers x M QPs
> AH objects, each a syscall and a kernel object. On UD and SRD the AH is t=
he address, and the QPN
> and Q_Key go in the WR.
>
> Is there something in UET that needs the QPN bound to the AH? Could the A=
H stay the network
> address, with the QPN given per WR, and an AH-level QPN left optional for=
 the address table?

The UET Verbs spec puts the QPN in an extended AH, and an address table
entry has to name a full target (address and QPN). Those stay. But I
agree N x M AHs is a problem for a device like EFA. I'm working on v4 and
letting an RU WR take a plain AH from ibv_create_ah() with the remote
QPN in the WR, like UD. That's all rdma-core and provider, the kernel
doesn't change.

Thanks,
- eric

--0000000000008e40580662b1b8c0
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
Ldxf930IzIe8izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgqy+afZN7p8EBS55l
PatetS4M17CKWMpI4+tST4vJUekwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE1MjAwODI1WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAlcFBH1H9hLhUXzVaF17oJl1pGPMFaIeLJ2p2V4DdDbKrF3mG3z4e
b3wDupP+t8Xaz7UepGjNR6ApZOm9Rx4CKfpjACcZjuBAWUoNIJFAeXIujPAovUG/PPvLgN60xv97
0wHsgpdG6r8VyWMZhveG/gmClOtZsaUH1A0YUYyH+eSCLPAnoe7P5auKI5kflPoiCUDvFvts1XDg
IGOsOqCW1/XZ8rJzBWa5+6+2m0dM2+4PD9ysSQQjt2BQObdwltxn2uHhBzICnuO7+QQJH0odLHCO
jISELrjjXGbbcGNn8kF6GxyY/zl6p1mXN767JSJLoDegmeXpT8JWMY6qyyE6Kw==
--0000000000008e40580662b1b8c0--
