Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363701;
	b=RrYMJyABE7XqELCK5NMbni9FR1wO4o2YCwx5Ijkk7wUSMF0wTxqlsnmE/ImeAVQcG6j6
	 KQYUoNZeB7nTdf2Usv/tvRFdzIKBh76vMAHLzcw6/Pr41OlFfQRyaYEOLOSF9Znn93MWf
	 BjjwRFEXKIzKZeYXr+LhE81ym96z6bsm+FxaAtZrTWZOJOqYkgN/Me4w10zhMM3Lyf3xq
	 oX/iyYWYWpXVPxeBbRLusjHM3j651vaRoVQObyj7N0lwdx/i7SrTHnUy68NSDnCHWU9gv
	 E6c7frb8420ACK211msurZBYyDpLmBtuUXs+Uow+6Nj4u55EQ2soErGwLj4mzUF43pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363701;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=lX3Nzw5LnOLAESusrfDan+9/+3/rRcamMcmo1Z5NUo4=;
	b=QyiqyiU3WSzF9JsoBSR/B9kP+40YHz2S0ScPQWCt3DGPs3JLmnbBaJjdj1IGBCkm/nR9
	 Cf1fdumHZN2kINpZBOogcemTfDETFqYaB1NNONS4KSOUPe55ErJ4Ecy42b5cOGz1qzzqc
	 UpF96EoBH891pEvd5dNE2SwVM4mynqfiXT6b/YMGLolBTX2L0as2A9MRCdPoscU1X3fZe
	 ZiXX+VtSFX50uqslXqr7zU+554leSAaINUVTIDHlXJN75dWmpmBinmrbVd5WQMlNtIocr
	 9b+eyrjFkUgAjYfO7S/ZXpMMqG6RMBiCqQeoLhcHbQFedwlIu7jacT2v2+2y9U9e/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=G9ACC+za;
	arc=none smtp.remote-ip=209.85.128.228
Received: from mail-yw1-f228.google.com (mail-yw1-f228.google.com [209.85.128.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0044606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0044606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=G9ACC+za
Received: by mail-yw1-f228.google.com with SMTP id 00721157ae682-8b51871c5c4so15555257b3.1
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:41:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363700; x=1797968500;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lX3Nzw5LnOLAESusrfDan+9/+3/rRcamMcmo1Z5NUo4=;
        b=HZpxT1khpZJKb84SnDfMl6r9WRbNQDEQ++7eZ8oVlTIhinXNEvAvqUG1ixNKMlFpAg
         ar29ts2Fd3ba3j9kcIPwKv2Lg+UjaXvX63UJQ08YFsJ1Jg3qnz64moRW5jwyOynLTJPM
         lxglcLPsQIiDFJkot1dGSoRrrZBCraBfdfVYzroTLgRd56HJv49/zgXUXm19H+jHH2VB
         /fddvmZeKTCyOzmrBL0q0QUEtWw0N5DVGvoRsbVLMPvdEHqmKC5kgcc54mbdg8I/KbR5
         otCdWaHp/JRz3kvi6SbYVt/gPF46Inzky4ukYx3h4CdY/JQHMcIzLWtsWS6UZwerBU+u
         o5Tg==
X-Forwarded-Encrypted: i=1; AL+hErEPCJ9XMEExzT4MsOa8BxJrCbus/A95ZfSgnt0D0M4FPXO/QB+7qcgsXC8+8enQbLPIXOyhJpxW+5np@vger.kernel.org
X-Gm-Message-State: AB4q+uEmOngTR3gxstZsnEA1yH9jqciaGwpV+3s9w0jVZZwQFWRwd3JV
	28NyGZu1XTGYuQcIbNmgesiwXpaynXN+UZ5i+oznA0ZJon/n1YZiVED0WRU+K35o+bhglzEJG2Y
	DKV+ITEmXhnj5i5sQNYSImpA4DEP5/GG2jB9/Vp6LlAHEhHRyljx9aO8Xf0QJoN6qljSy+SiaUm
	jzRTC0rlQpF2uMu/j59TgesK+i3KZY/l2tncZTXQnFnWpL7DcsC5vJarQxiuGPYNg/Pu2/Qg+Fe
	gFNw1HPVWABZA==
X-Gm-Gg: AZFdTZf3jLQ23W0jxSP1XumfXF+Z5EUF98EpjAfuAY4GijhDRvV3T62N47ujHp9akHK
	NPQBCfpmuRjIMGHWiJ8pd5PByDirxdqTpyCc+tdc0IjGI/Kp3wTreqfUh+YdFZfCo92tZsqNIJp
	LRULdX9tQClsp4C1iouhyjVQDNe7w9MWGNLYGV/+ozs2vdRKbhewNU2aJovYwiOIcIdcRSVHWz9
	6Gfaa21JkwF4zzBefaq7dD4XrjclnBrxO+PO3qawN5LSwbwRhezBwl0BGLgoKj6zafh7OYWoYRw
	9R56l/eeB7+5wD3VwGTkHg8NLTFVkEd9yow3bPmMDcnfgOOOBPLmDK/+NnSOnlXlTsNf4vHUH54
	DjtSYABoSi2jVoQ/Vqa+utWZT3BzjwM2+C+LDNv87pa2rOkzat6Q72X8qVHNQRilehxEyFgYRIh
	7hd6uacCE/8WQlzmyJbQOhZhxQ5sxqXeN0
X-Received: by 2002:a05:690e:e08:b0:67d:e460:78c1 with SMTP id 956f58d0204a3-68092444558mr1154750d50.24.1797363699713;
        Tue, 15 Dec 2026 11:41:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680953624dfsm78980d50.18.2026.12.15.11.41.39
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:41:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55f02be983so124298966b.1
        for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 11:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797363698; x=1797968498; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lX3Nzw5LnOLAESusrfDan+9/+3/rRcamMcmo1Z5NUo4=;
        b=G9ACC+zaNPm5R9/uYDdP9XtyGZwLzCxySvJWa8meBiJ9hNbQ/fDxng8jAXjzi7+87N
         Ofq2/Ft0Z4VNLhFudQIVsxn63djElUaHJc+mSriGnFCaKBet+lF2N/TYEX1SB6Cldy+e
         Gx89N12zrmcff5qCo3U3ECT29W3QjOCItJxiM=
X-Forwarded-Encrypted: i=1; AL+hErHNOkWvoWWS02h5WWAegRJnujMgBWnYAw/+yi6sQ1JDR8q6PTcWIJBCvHYfmSa/eptMkjI9ewYFdtM6@vger.kernel.org
X-Received: by 2002:a17:906:ee89:b0:c51:2064:1958 with SMTP id a640c23a62f3a-c566e42596amr55035566b.2.1797363698092;
        Tue, 15 Dec 2026 11:41:38 -0800 (PST)
X-Received: by 2002:a17:906:ee89:b0:c51:2064:1958 with SMTP id
 a640c23a62f3a-c566e42596amr55033366b.2.1797363697512; Tue, 15 Dec 2026
 11:41:37 -0800 (PST)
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
 <20261109-uet-ib-core-v3-6-3e7e7ffed2e9@broadcom.com> <20261116144920.GE34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
In-Reply-To: <20261116144920.GE34010@dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com>
From: Eric Davis <eric.davis@broadcom.com>
Date: Tue, 15 Dec 2026 11:41:07 -0800
X-Gm-Features: Aa3M54qOlcsVIfz_2TcKKqw3Li8Ta9PLOO-TnPvIQV1LvzrGORMfup_lHgiZxT8
Message-ID: <CAMouMYJits5o+0-4-eZiAiw7pYQVLHnYAfrGwYVXOJ-jQuZSiQ@mail.gmail.com>
Subject: Re: [PATCH rdma-next v3 06/13] RDMA/core: query the semantics a queue
 pair type guarantees
To: Michael Margolin <mrgolin@amazon.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000c7a3790662b15822"

--000000000000c7a3790662b15822
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 6:49=E2=80=AFAM Michael Margolin <mrgolin@amazon.co=
m> wrote:
> These bits describe ordering at the target. Is completion order meant to =
be covered too? It can
> differ from placement order, and it can differ between the send queue (co=
mpletions vs post order)
> and the receive queue (receive completions vs the sender's order). Would =
it make sense to report
> those separately, so an app knows whether it can rely on in-order send co=
mpletions, for example
> for selective signaling?

Good point. UET leaves completion order up to the device. v4 adds two
msg_order bits, one for send completions in post order and one for
receive completions in the sender's order.

> Some devices can do either per QP: an RDMA write with immediate either co=
nsumes a posted receive or
> completes without one. With the subset check in 10, how would such a devi=
ce advertise both, and how
> would an app ask for the mode that doesn't consume a receive? It seems mo=
re like a mode the QP is
> created with than a guarantee to relax. Would a separate create-time choi=
ce fit better, with the
> device reporting which modes it supports?

Agreed, it's a mode. UET leaves it vendor defined too. v4 adds
IB_UVERBS_QP_USAGE_IMM_DATA_NO_RQ next to IMM_DATA_RQ. The query sets
every mode the device supports and create picks at most one. Picking
neither means consume a receive, same as today. It only applies to RDMA
write with immediate, a send always consumes a receive.

Thanks,
- eric

--000000000000c7a3790662b15822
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
Ldxf930IzIe8izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgRQsgjoOG1xT0BhBr
8lk8em4J6FvL0EGXK9Yqr8ECjywwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMjE1MTk0MTM4WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEABMfEJGuzpzTTcgQi1N4RWADnk3kU/Yz9siMZ4UZJUg2xzpLAeRhC
nKMie5aoJVwn3gnQQNY8977XgatsUXwLydrGqLJMT898SSdSsl9vwPFhxtvvnSBOyhcu6Pvue9EV
FWm2N2DJv01+B+RjZeCxDgPJmuQhbD8kFxMiCbTbONc4mlDPABiTVAmzbcyg6uEqYk6Sa931uQU/
jBQgA42G5m598EveP/OGJyBmQ/BWeEM6dvfNGZ5tx5qy/WqTiDKMcBOgbCAoqEbV+2dbsxpiG8bI
0USddjK09l2H90Q4SRQ1UgvVubbKIg9BYDhxWz7Tx4Ju/woRj7EugmvJLfeecg==
--000000000000c7a3790662b15822--
