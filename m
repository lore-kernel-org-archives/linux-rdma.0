Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728499;
	b=LPZb0Ne2J9sz+zRJs20dMVUlV0/NJsSTH0vqxD0cdNwSRK57t11FTO5CCrl87aheJ0dY
	 oXsMmNYmcFaWZ39hkP979yQtryXcNPIOxgHQN/Uv/EmYL688kZLTzFnVwlSetFzZbEwik
	 gzxXUzKcGo5A8GB2b3dTQrMcWESfyTI2kZKVVuHBkHCpd+ovCDBvZs2hsI1AROjBxbi3s
	 RwUTY0uCfjiT2nVOhICxfKpcPlPvdVqzoHgIq6g3uhkqt1b36eemY2EWRXp3Br4YSvwn4
	 /J6bdaLgfvqdGAtF2Uec82OEzgivSaybMlnM5rRX+WcDtl2jMfasNgIJbHgFQaNLXTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=feVtomUyJS0V1H/3u7TZ23JacaYOav6/z0dJJoi9sUc=;
	b=mGBrmwmWvV9F0dLBgIsQJwQKikX0GWoCvXGGE4Q6NyDZ8OnXP8gPdG+bcwVSxr54ox4v
	 xI/V0w9tVnrV3FzrRQcnnEeR5XTo9TlDXrcqyvJ5I35X7PtPYityy2dfp9Y9+Zf0prtOL
	 a9AXKqvBCtjRXYUeG3SMxMCWdmgwCycbiNvp6cuGZ4bq6cb9DdnlX3Qk5nFKeN39MgiOO
	 BFN5yAgnZJGjeDyTI4tB/axUqykny4dnTl/nICB1+MIm/QzxDbEfBfEc7jgvMTLGUzbLr
	 Ia0PWRm5kdvOYeElGFgZiaKIwExfzhMa+dzH04BKrErabG/FI4tD5ELH3krPjcb+vAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIKUOi2E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18097606A336
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 11:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18097606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VIKUOi2E
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a41f145599so177029f8f.0
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 03:14:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728497; cv=none;
        d=google.com; s=arc-20260327;
        b=EhihgfJN8UPfqdD7XER5eXDlPS/gSrrwIFq92DPoeqk5zEe3DV18TO04IfU6jowN69
         ecoTq4w9orexDAMIqR8W5Wek8FWMfk7BnqvqhLmC8Mc4YrChMKzIiUnXieiXN0swkQX4
         t1lo+BvC2NW4lxUYaivBO0MiNMC26TYOmqg0IdX4gG/wO7Wy4wvFC1HcFhQu9DfhUyTx
         CLqKZg8y0nYNgjWHHl4RTdRqmMd8zxxcNaM8JaaGsbmSGggAUFt2u0nTYT4LElSRgSf2
         VJOeY5GBpgSEYZg607MuhLOJeB/F0a3XiHFYQXQiLXFbDCbTp/vW+TuNQMaFvtZYRUw5
         cETQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=feVtomUyJS0V1H/3u7TZ23JacaYOav6/z0dJJoi9sUc=;
        fh=SGpArZZlbzCmmtzRz2MFEnp45ddg5GOGXU0iUEs/jKs=;
        b=QwKMEcloH7QLTpcYrWM9t1CTU5URR1wWSbPTS3y7kd43zMM/3Z9viFLIru23hwX5qW
         2qvixS5VfoojKf0y+AZVZumo8uLI0ZpNuZdPThTxZ0vR9cVJlXWD57Viu50Ubj7hYXj7
         xK6cwmZUqJsFz9kB8SQ689zIc4c81j7klqDY2m5r7JVNiXKMxPTEsIOdzW7Hjm2WCZcD
         TTt5xY5YnAwElslR+D5ev80yh23zYOlE0FakWL+yji7ciJNKRjOobQtmKYdK8he0XObV
         k4pyUGMGoJTuSXe283x2F/gFkpCFvWfXGxCDtypShCXIpE1owpE8VdkwC/2ljTr2lQHU
         wHfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728497; x=1797333297; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=feVtomUyJS0V1H/3u7TZ23JacaYOav6/z0dJJoi9sUc=;
        b=VIKUOi2E4w29/8NqteuX/EL+Dn4wGItfo7Yb2DYpRoTS8oX4oViYCj58QP5wEx0TBF
         kBir5YCH7KeWGHJZnFZ1N40lNTx9i/t+xdfhatkWvFwX35wqJlVv2EO2B29Gve97XcdL
         uSDNQwkj3YAqiSpS/nSQodMuD3P4j6Es0Z+dlWuBBzbt5KbaIbg6ac+WddwmJBUe4R3Z
         oXvhOJSuok2B8qyo4XGeduktqALwzfgN0OM2CaY6MMR/ft8GMGiiOaMrrJx6pGF7n3tn
         HgLU9WxeLES08YbudeubxOTd45QhyqHjcTRxQr3aYeOnWOEatrrJwAs8ZCuWXYKDpqyl
         URLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728497; x=1797333297;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=feVtomUyJS0V1H/3u7TZ23JacaYOav6/z0dJJoi9sUc=;
        b=KWILbU6jy500l+65jw7KsT6/HWR3WiJ0GNJFtSn1qgMnYN7kSwkbinu9OmcQJc7BQl
         K7lXqsC5erlv52XA818OFXKLNMrFrVf3Sm852VhlFRAYIahZhrXz8PpykwoFmThkAaEc
         mLkkv8w8w+6KTl2J51Qc8hGDWBwcKJzE1UmXyGOODBN8/DV7zmoMdf/zkJgPj97+EiPs
         xxkV+PTkTPaV5ZhjboJXJ0lsLWO46s2S1xeMuZBoOhVziNa2SSY53CEjNkNbDKotBcGi
         9hv3OJ0GQNc/efOhXraNQbiXXAH/XyLK0qjwMdNMNIs2LkYM5R056SpF7NPlIHini9mK
         yuIw==
X-Gm-Message-State: AB4q+uGK4rdr/mL+BqqnMfbvnA/UzltQsVGiWK3mm9HPArqbzNqk5c6A
	48XppKHMMnsSwe4+rAzVFRQ+4oT180f0IHginpPqjdgxiOGcnsLH4mJm1r1U10YPvejKwhcA4GI
	YHDamGC25hsRs0G+ATlVlxJpcfBVJjYybWzlq
X-Gm-Gg: AZFdTZdRfKmI15JXmnHuRTbhFueSjNUHs+svash42/hnn6GdPHes/H/4cz8JbIW6LJb
	xbXVv1MDu4EyYjhUHqnyFPbOtlAmxMTqsR0dhbkKElLj4jm/qpZONcqi/iu4iABCghN+luYWgib
	N/vWpAphVhJ2fBXDtEX6PyeHg31dQudeiRnLjCKniUC/SD60dDYcZ6DuL9yZX1Q9Cr+2fw2hosc
	0tgcE5lHXupsL7UQpU6PgWhFM3wZZ6CxhMBWtBbk28dgdjukTlXqTtLOCip/EPaCYyCU7dhSVhS
	fp7o28F6Hj3Buokl0pYW4QXQIok92Cq//ETgA0IidVX9ubDkII8AmqguzGnROmtT8hvkFFx3htw
	Dm3Hde5eqvOcRIJpnJd0l8l8trcvZgs299GUkZj9uKHvJLkaNKRWFQ4O5KvJilyHKcSZ4vytp99
	UZo2s4HGAq8R7ElJECRU8=
X-Received: by 2002:a05:6000:5c4:b0:48e:6651:d82b with SMTP id
 ffacd0b85a97d-4d4289e2405mr22469735f8f.2.1796728497368; Tue, 08 Dec 2026
 03:14:57 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?67CV7IOB7ZiE?= <z2ad0nam@gmail.com>
Date: Tue, 8 Dec 2026 20:14:45 +0900
X-Gm-Features: Aa3M54refHchItoimFuvMC0novMILqq5qohAMx6eXHiKULfmgibiT9eWp944U_w
Message-ID: <CAJ3pJaUWWGZ2FLHNDDm2i=nbsV_XJh4LHobgUKvidnDEThkP2A@mail.gmail.com>
Subject: [PATCH rdma-rc v2] RDMA/ipoib: Check that a new child's parent is an
 IPoIB device
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000d812cd06621d730a"

--000000000000d812cd06621d730a
Content-Type: text/plain; charset="UTF-8"

Hi Jason, Leon,

This is v2 of the IPoIB parent check patch.
v1 -> v2: fixed the Signed-off-by format; no code change.

v1: https://lore.kernel.org/linux-rdma/CAJ3pJaXDzGoEMJ_0YTjzo42Ka3vMrjU4Bzavcg8no4=HUi-FhQ@mail.gmail.com/

The patch is attached as a plain text git format-patch file, because
Gmail web turns tabs into spaces inline. It applies with git am on
mainline 36727e33dc6a.

Thanks,
Sanghyun Park

--000000000000d812cd06621d730a
Content-Type: text/plain; charset="US-ASCII"; 
	name="v2-0001-RDMA-ipoib-Check-that-a-new-child-s-parent-is-an-IPo.txt"
Content-Disposition: attachment; 
	filename="v2-0001-RDMA-ipoib-Check-that-a-new-child-s-parent-is-an-IPo.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxelqnf60>
X-Attachment-Id: f_mxelqnf60

RnJvbSAzZWMyMmZkZDFmMWE1MTZiNjRiMWJiMjMwOGVlNjEzZGRlZmZhMmU4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTYW5naHl1biBQYXJrIDx6MmFkMG5hbUBnbWFpbC5jb20+CkRh
dGU6IFR1ZSwgOCBEZWMgMjAyNiAxNzowMDowMCArMDkwMApTdWJqZWN0OiBbUEFUQ0ggcmRtYS1y
YyB2Ml0gUkRNQS9pcG9pYjogQ2hlY2sgdGhhdCBhIG5ldyBjaGlsZCdzIHBhcmVudCBpcyBhbgog
SVBvSUIgZGV2aWNlCgppcG9pYl9uZXdfY2hpbGRfbGluaygpIG9ubHkgY2hlY2tzIHRoYXQgdGhl
IElGTEFfTElOSyBkZXZpY2UgaGFzIHR5cGUKQVJQSFJEX0lORklOSUJBTkQgYmVmb3JlIGl0IHRy
ZWF0cyB0aGUgZGV2aWNlJ3MgcHJpdmF0ZSBkYXRhIGFzIHN0cnVjdAppcG9pYl9kZXZfcHJpdi4g
VGhlIHR5cGUgYWxvbmUgZG9lcyBub3QgaWRlbnRpZnkgYW4gSVBvSUIgZGV2aWNlOiBhIFRVTgpk
ZXZpY2UgY2FuIGJlIGdpdmVuIGFueSBsaW5rIHR5cGUgd2l0aCBUVU5TRVRMSU5LLCBhbmQgYSBi
b25kaW5nIG1hc3Rlcgp0YWtlcyB0aGUgdHlwZSBvZiBpdHMgc2xhdmVzLgoKQW4gdW5wcml2aWxl
Z2VkIHVzZXIgY2FuIGNyZWF0ZSBhIFRVTiBkZXZpY2UgaW4gYSBuZXcgdXNlciBhbmQgbmV0d29y
awpuYW1lc3BhY2UsIHNldCBpdHMgdHlwZSB0byBBUlBIUkRfSU5GSU5JQkFORCBhbmQgcmVxdWVz
dCBhbiAiaXBvaWIiIGxpbmsKb24gdG9wIG9mIGl0OyBydG5ldGxpbmsgbG9hZHMgaWJfaXBvaWIg
b24gZGVtYW5kIGZvciB0aGF0LiBpcG9pYl9wcml2KCkKdGhlbiByZXR1cm5zIGEgcG9pbnRlciBy
ZWFkIGZyb20gdGhlIFRVTiBkZXZpY2UncyBwcml2YXRlIGRhdGEsIGFuZCB0aGUKY2EgYW5kIHBv
cnQgZmllbGRzIGJlaGluZCBpdCBhcmUgcGFzc2VkIHRvIGlwb2liX2ludGZfaW5pdCgpLiBPbgpt
YWlubGluZSBhdCBjb21taXQgMzY3MjdlMzNkYzZhICgibXlyaTEwZ2U6IGZpeCBhcm02NCBidWls
ZCBlcnJvciIpLAp3aXRoIEtBU0FOIGFuZCBydW4gYXMgdWlkIDEwMDAsIHRoaXMgZW5kcyBpbiBh
IGdlbmVyYWwgcHJvdGVjdGlvbiBmYXVsdAppbiByZG1hX2luaXRfbmV0ZGV2KCk6CgogIE9vcHM6
IGdlbmVyYWwgcHJvdGVjdGlvbiBmYXVsdCwgcHJvYmFibHkgZm9yIG5vbi1jYW5vbmljYWwgYWRk
cmVzcwogIDB4ZGZmZmZjMDAwMDAwMDAxOTogMDAwMCBbIzFdIFNNUCBLQVNBTiBOT1BUSQogIEtB
U0FOOiBudWxsLXB0ci1kZXJlZiBpbiByYW5nZSBbMHgwMDAwMDAwMDAwMDAwMGM4LTB4MDAwMDAw
MDAwMDAwMDBjZl0KICBDUFU6IDEgVUlEOiAxMDAwIFBJRDogMTA1IENvbW06IHB5dGhvbjMgTm90
IHRhaW50ZWQKICBSSVA6IDAwMTA6cmRtYV9pbml0X25ldGRldisweGEyLzB4MTQwCiAgQ2FsbCBU
cmFjZToKICAgaXBvaWJfaW50Zl9pbml0KzB4YTgvMHhlNzAKICAgaXBvaWJfbmV3X2NoaWxkX2xp
bmsrMHgyNjUvMHg0ZjAKICAgcnRubF9uZXdsaW5rKzB4MTE5NC8weDFmMzAKICAgcnRuZXRsaW5r
X3Jjdl9tc2crMHg3MzIvMHg5ZTAKICAgbmV0bGlua19yY3Zfc2tiKzB4MTFkLzB4MzUwCiAgIG5l
dGxpbmtfdW5pY2FzdCsweDY4Zi8weDk0MAogICBuZXRsaW5rX3NlbmRtc2crMHg4MTUvMHhmNTAK
ICAgX19zeXNfc2VuZHRvKzB4MzNhLzB4MzkwCgpBbHNvIHJlcXVpcmUgdGhlIHBhcmVudCB0byB1
c2UgdGhlIElQb0lCIHJ0bmxfbGlua19vcHMuIGlwb2liX2FkZF9wb3J0KCkKc2V0cyB0aGVtIG9u
IGV2ZXJ5IElQb0lCIHBhcmVudCBiZWZvcmUgcmVnaXN0ZXJpbmcgaXQsIGFuZCBjaGlsZAppbnRl
cmZhY2VzIGhhdmUgdGhlbSBhcyB3ZWxsLCBzbyB0aGUgSVBPSUJfRkxBR19TVUJJTlRFUkZBQ0Ug
Y2hlY2sgdGhhdApmb2xsb3dzIHN0aWxsIHNlZXMgY2hpbGQgZGV2aWNlcy4gV2l0aCB0aGlzIGNo
YW5nZSB0aGUgcmVxdWVzdCBhYm92ZQpmYWlscyB3aXRoIC1FTk9ERVYuCgpUaGUgcHJvYmxlbSB3
YXMgZm91bmQsIGFuZCB0aGlzIHBhdGNoIGFuZCBpdHMgZGVzY3JpcHRpb24gd2VyZSB3cml0dGVu
LAp3aXRoIHRoZSBoZWxwIG9mIGFuIEFJIGNvZGluZyBhc3Npc3RhbnQgKENsYXVkZSwgY2xhdWRl
LW9wdXMtNS01KS4gSXQKd2FzIHRlc3RlZCBpbiBRRU1VICh4ODZfNjQsIEtBU0FOLCBDT05GSUdf
SU5GSU5JQkFORF9JUE9JQj15LCBubwpJbmZpbmlCYW5kIGhhcmR3YXJlKSB3aXRoIGEgcmVwcm9k
dWNlciB0aGF0IHJ1bnMgYXMgYW4gdW5wcml2aWxlZ2VkCnVzZXI6IHdpdGhvdXQgdGhlIHBhdGNo
IGl0IHRyaWdnZXJzIHRoZSBPb3BzIGFib3ZlLCB3aXRoIHRoZSBwYXRjaCB0aGUKcmVxdWVzdCBm
YWlscyB3aXRoIC1FTk9ERVYgYW5kIFJUTkwgc3RheXMgdXNhYmxlLiBDcmVhdGluZyBhIGNoaWxk
IG9uIGEKcmVhbCBJUG9JQiBwYXJlbnQgd2FzIG5vdCB0ZXN0ZWQuCgpGaXhlczogOWJhYTBiMDM2
NDEwICgiSUIvaXBvaWI6IEFkZCBydG5sX2xpbmtfb3BzIHN1cHBvcnQiKQpDYzogc3RhYmxlQHZn
ZXIua2VybmVsLm9yZwpTaWduZWQtb2ZmLWJ5OiBTYW5naHl1biBQYXJrIDx6MmFkMG5hbUBnbWFp
bC5jb20+Ci0tLQpDaGFuZ2VzIGluIHYyOgotIEZpeCB0aGUgU2lnbmVkLW9mZi1ieSBsaW5lLCB3
aGljaCB3YXMgbWFsZm9ybWVkIGluIHYxLiBObyBjb2RlIGNoYW5nZS4KLSB2MTogaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvbGludXgtcmRtYS9DQUozcEphWER6R29FTUpfMFlUanpvNDJLYTN2TXJq
VTRCemF2Y2c4bm80PUhVaS1GaFFAbWFpbC5nbWFpbC5jb20vCgpOb3RlczoKICAgIFRoZSByZXBy
b2R1Y2VyIGlzIGEgc2hvcnQgUHl0aG9uIHNjcmlwdC4gSSBoYXZlIG5vdCBwb3N0ZWQgaXQgaGVy
ZTsgSQogICAgY2FuIHNlbmQgaXQgdG8gdGhlIG1haW50YWluZXJzIHByaXZhdGVseSBvbiByZXF1
ZXN0LgogICAgCiAgICBSZWZ1c2luZyBBUlBIUkRfSU5GSU5JQkFORCBpbiBUVU5TRVRMSU5LLCBh
cyB3YXMgZG9uZSBmb3IgdGhlIElFRUUKICAgIDgwMi4xNS40LCA2TG9XUEFOIGFuZCBNQ1RQIHR5
cGVzLCB3b3VsZCBhbHNvIHN0b3AgdGhpcyBwYXJ0aWN1bGFyCiAgICByZXByb2R1Y2VyLiBJIHdl
bnQgd2l0aCB0aGUgSVBvSUIgc2lkZSBiZWNhdXNlIHRoZSBwYXJlbnQgY2hlY2sgYWxzbwogICAg
Y292ZXJzIGRldmljZXMgdGhhdCBnZXQgdGhlIHR5cGUgc29tZSBvdGhlciB3YXksIHN1Y2ggYXMg
YSBib25kaW5nCiAgICBtYXN0ZXIuCgogZHJpdmVycy9pbmZpbmliYW5kL3VscC9pcG9pYi9pcG9p
Yl9uZXRsaW5rLmMgfCAzICsrLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvaW5maW5pYmFuZC91bHAvaXBvaWIvaXBv
aWJfbmV0bGluay5jIGIvZHJpdmVycy9pbmZpbmliYW5kL3VscC9pcG9pYi9pcG9pYl9uZXRsaW5r
LmMKaW5kZXggNTNkYjdjODE5MWUzLi5iYTUzODQ1YjJjMTUgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMv
aW5maW5pYmFuZC91bHAvaXBvaWIvaXBvaWJfbmV0bGluay5jCisrKyBiL2RyaXZlcnMvaW5maW5p
YmFuZC91bHAvaXBvaWIvaXBvaWJfbmV0bGluay5jCkBAIC0xMTMsNyArMTEzLDggQEAgc3RhdGlj
IGludCBpcG9pYl9uZXdfY2hpbGRfbGluayhzdHJ1Y3QgbmV0X2RldmljZSAqZGV2LAogCQlyZXR1
cm4gLUVJTlZBTDsKIAogCXBkZXYgPSBfX2Rldl9nZXRfYnlfaW5kZXgobGlua19uZXQsIG5sYV9n
ZXRfdTMyKHRiW0lGTEFfTElOS10pKTsKLQlpZiAoIXBkZXYgfHwgcGRldi0+dHlwZSAhPSBBUlBI
UkRfSU5GSU5JQkFORCkKKwlpZiAoIXBkZXYgfHwgcGRldi0+dHlwZSAhPSBBUlBIUkRfSU5GSU5J
QkFORCB8fAorCSAgICBwZGV2LT5ydG5sX2xpbmtfb3BzICE9IGlwb2liX2dldF9saW5rX29wcygp
KQogCQlyZXR1cm4gLUVOT0RFVjsKIAogCXBwcml2ID0gaXBvaWJfcHJpdihwZGV2KTsKCmJhc2Ut
Y29tbWl0OiAzNjcyN2UzM2RjNmE3NjU1ZDUyMzcwYWZiMjI2OTZhMGI0MThkNzBjCi0tIAoyLjQ3
LjMKCg==
--000000000000d812cd06621d730a--
