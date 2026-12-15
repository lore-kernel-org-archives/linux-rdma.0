Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364410;
	b=cRlCJXmNu+QFBWopdCiycG2zZ3GeP/NyYvmeDpch+vaf4VWUTM63ksiAYJ147Kj+/4Ap
	 bLfb3HfEmQTCU6QBjGVltX7VNi+1zHqslDJ4tgn5EYu/IvgKPZSF75ZaMRLcxivgRwwPv
	 KTjhYhsx3OMQMWHHWDNZbkWnythbxwZrQfK5x8LBIOGjEkFlgsNVThWV8C3AWiwQQFo5F
	 dy2UepX8oF4p+OP+m5SIug/M08lR/pOo2hv1rcjDCk9v8D/fEqDrs/uIG7VKJ8d9sOS1j
	 gC3d0pHeF9nfJbJ0uYYHkcGP6oPuU+YnHz7Bnl8B+44ACM9L3Dr/aBN0gcQpiXSInuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364410;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=022RPrbnYB7tjo0hdJVZKLbGp26hQM/SUhaHAGcSj1Y=;
	b=ldfHEYpm5IAeLjeYsNkOEZ0xA7IlVSKtZ2SD1mV6Jqtbh8yyIDL6JatnzNEe8sjjdXF7
	 ehdT2cGP58hlC14CZ3KgxB+9jkVKhjBhudWbzs62M+kRL+cqLgIYBVtaBH5E7oPUZ+3P0
	 200Ud20h0Nxu3VBktZfg+L58CCcPps5P6ugO+K/o4GXC8Y0DjhxtGR/5FMP0WmX7eZHZM
	 EsKqqDRcPfkBog84DB203qBhhK2rDzMrr4Anv5y96Zleqaqhtvb5amCincqp9bzKaBgmO
	 1Ese5FcgFxGxd1iYl/18YGk017lEyszSKYD8BeZsVoKLqldjFG4/Bvary0N3RlMS6xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gXZuN5ji;
	arc=none smtp.remote-ip=209.85.222.100
Received: from mail-ua1-f100.google.com (mail-ua1-f100.google.com [209.85.222.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC546606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC546606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gXZuN5ji
Received: by mail-ua1-f100.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so537456241.0
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:53:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364409; x=1797969209;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=022RPrbnYB7tjo0hdJVZKLbGp26hQM/SUhaHAGcSj1Y=;
        b=HSLJORP6qquAhOdbzWf+0AnQUHOJ674YxOUji+TrFwvvLShg7+bG/Pu2kDkiPFMGnj
         mWuXv4w3saSIPLU4+WhL8uhPibjQ+suf6TD3z12Yh/sul0a3S7QG/hISVBBZh/sKziJS
         en/J3/63NLJU9lMOtJzGgQLIS+Nq2ad8PJQPRTQHUHZ/Yl3sri3/oWFVaMTRezxhl1GY
         gUFvyd/aOM2PBJzm6oOHnZDBGCbk2xek5IXcED+7IL3hd2DC87Wucr3AFGezmwnrU/F5
         KdUYl4ZH/uOdbuiyUO+hmgNN2Xwm8zIYjDgIdlaJLda187Lsd8MqF7UarHtHRmMlfAln
         etbw==
X-Forwarded-Encrypted: i=1; AL+hErGv4BnuV6LOz34R0A5yfzlo7P0QDsqDHwSTihcLq5S05oUyibrN8P3xFD0uOWYXDh9fZcRVpeCnlgrV@vger.kernel.org
X-Gm-Message-State: AB4q+uHSoGSzK3K5UpPtAWoB5OTPmA+Btpi8sSVvZVzD36fTagrsDOxj
	oLcmjLMj0occ3hfFaU1+ssLAZDRf5RdAHnam+mFzpnl6V7IvLH/hlOAocL6SZrRWX01ka0sQWX7
	cWHopLF+n6Buqj2x4LRJqOuXAmHVu85ICb26NtVxvUTIL/yNRjJt30+R5JtUGsU259k3OI1APCZ
	JbLvK4tPXTDDkRfO/U8J3aCXWNnH3ohmR9lbFROYyopo5z5mmbEPBQXKP9FcupU6f8NmXQzcC7d
	GKdcw8pC1WhOA==
X-Gm-Gg: AZFdTZcN+/i9DYR4JKP+DMPh6yWS+1gPzbLMoCC/dDOqHMbzyXlRmmXzRLZ1T65e8ps
	PUPdighmXQlveNDCF8CFJXIFmCNbWttpbf2MorbDKgD7XeG5baaKLRVxDNY4F8vX9T9XljRNpak
	eFwxtYG9DYwjbo2I4tdwH94NjwwOJVR2ns3/fAOzx+cPUlFB7WOTjJWtfbqgYS8I+x8NxNqGMlD
	f4GKIoX8wn9zH97GMTEFS6YMeOL5FW5EiezOTXf6W0l6G49yH/Tn2LlgVeJiEAff4zoqVY+2T8P
	FrT7risD0EqRPxo1ovdViitbd5QJBiUxMek9awyduskzfOQHWbAEZtUJ0rwK2T8TM5yEbkXnNyB
	jcRVQD/Bk2uyPCPVcxD+7xCl9IOEK9LDm+PFr58IUe2fmZ+e/jeNF3x/3mc8RBQ8EwDZH7fDnya
	D5psY3x276XnHAXx2cz00f757Q1JJNTA==
X-Received: by 2002:a05:6102:c8d:b0:7db:1d04:1bd5 with SMTP id ada2fe7eead31-7dbd25e893emr13506137.19.1797364408744;
        Tue, 15 Dec 2026 11:53:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a17002e08dsm158767241.16.2026.12.15.11.53.28
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:53:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c526d54addaso86037866b.0
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797364407; x=1797969207; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=022RPrbnYB7tjo0hdJVZKLbGp26hQM/SUhaHAGcSj1Y=;
        b=gXZuN5jit5b57S5+H4Txhf85muPG8yM8cohG3IJgPaaveu4bsG/++cgSSbHDTUnqPG
         CDHVRR3ZPcpuzFcWMitfoD/0PL9y4cyzBnv3l4aDSmp/nwTt02MgfO6JdDo5U7rIlpyX
         UWgyA7EG9beCXWBmRiWJCiCrd6yZCST53aYag=
X-Forwarded-Encrypted: i=1; AL+hErHRkfsUGXzBrNQ2RyWoXy9QsATSQZRl+WjrAnmD4eGIo0Kw3rSPRSS3kJSIlTEz5Jtupg+VqCzvGUuB@vger.kernel.org
X-Received: by 2002:a17:907:73c1:b0:c55:6b54:d327 with SMTP id a640c23a62f3a-c566e4648b7mr58628666b.24.1797364407082;
        Tue, 15 Dec 2026 11:53:27 -0800 (PST)
X-Received: by 2002:a17:907:73c1:b0:c55:6b54:d327 with SMTP id
 a640c23a62f3a-c566e4648b7mr58626966b.24.1797364406566; Tue, 15 Dec 2026
 11:53:26 -0800 (PST)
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
 <20261116143656.GA34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
 <20261116144830.GN2532299@ziepe.ca> <20261116152652.GA8275@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
 <20261116160344.GB2299285@ziepe.ca>
In-Reply-To: <20261116160344.GB2299285@ziepe.ca>
From: Eric Davis <eric.davis@broadcom.com>
Date: Tue, 15 Dec 2026 11:52:58 -0800
X-Gm-Features: Aa3M54oMHAc9iYDnCJU8bI0ydjUWID0_p8THEhUzbhyGw-pT9jtEi5bCUPyCi48
Message-ID: <CAMouMYL5vc1fQyuV70RJc9Xd8JLvPpU2wBbbCKFsOSzoKmPy-A@mail.gmail.com>
Subject: Re: [PATCH rdma-next v3 00/13] RDMA/core: Ultra Ethernet transport verbs
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Michael Margolin <mrgolin@amazon.com>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000000ad3320662b183c9"

--0000000000000ad3320662b183c9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 8:03=E2=80=AFAM Jason Gunthorpe <jgg@ziepe.ca> wrot=
e:
> That sounds like you are saying you have a job for the entire
> node. Which isn't the UET model at all.
>
> I haven't looked at these patches, but I understood job should come
> from outside verbs as it is something an external entitiy is creating
> and then sharing across alot of processes.
>
> If so then EFA could still have a singleton job object and that could
> be the deviation. One job only, and the job doesn't actually do
> anything to limit access.

Right, that is how jobs work in the series. Allocating a job needs raw
capability, so a privileged launcher creates it and the unprivileged
processes of the job import its fd. I'll make that clearer in the 07
commit message.

The RU QP itself doesn't need a job though. Jobs are optional on top of
RU, a device without them leaves out the job ops and reports
"max_job_ids =3D=3D 0". So EFA wouldn't need a singleton job, it just doesn=
't
have jobs. A UET device does and follows the UET model in full. I'll add
a paragraph about this to the v4 cover letter.

Thanks,
- eric

--0000000000000ad3320662b183c9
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
Ldxf930IzIe8izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgQFVsHzxld8GrZr+0
b7rneCUq0bowt8/XM3OGPe03/dowGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE1MTk1MzI3WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAR+v6LDQHfGrQxiW9ntLQbQc+n5/DpTnxEFRk1jV7+uy58rKCjfcp
NoH3CTNC5gTvfabFGGsT0VJW4T5P7JRKGcmiC4cwSopJBD29c78OzDA0NVlx+lxsA7CbeW84IPpt
XQBh7YSW1aiaOhK95Y94nA+9S7A9MQtdSjYxg2Hargll4QrCx5nBdGk5mOjaycwcFIteJN2wQNZp
Yr8od92LqXlO21QO5TWsBe5GEI2EUh4ifM3sUD9joLnyEgljWDULVD3mhKF3QYBNFlrZ4HgCVaq/
zHNTkKNgZv1LsA46om7nOsTMdYaXriSuQNJD66VzdgeGABWPezE3Hp2emuq3Kg==
--0000000000000ad3320662b183c9--
