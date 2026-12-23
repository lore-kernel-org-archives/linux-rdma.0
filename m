Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045987;
	b=x/mQ5ddj/jRtjB7ZzCEBQlzdj+NovwftpEhtPRr3qPGy07MT7CtVvL5GeE9lfBizHMlP
	 DqnwJWEUyEhVNbPw4xkhplxHXAn0DRGi6F6NmhfE2v/mmL+6iWY1AHoYf7EB1yHpTcD5p
	 2YLYXpqsWI1Qg7XbjfrHwQMhCKGv9cnkhmDFhX2ChLW1iVlq9B6r1ogS8dlV6rSaLRE20
	 RpEMbngNgSqiGN0S0Mk9VhOLz8QpcHIk7i5jq0mJvJJ7FvcmUA3LphZF78vFOgVG/GmwJ
	 toX6gpooh+vGUp7r/Ue/9DQ8rDrtSBAsMFRo+7TTrIjdtsEBM16L2QBA9YH3Wpasbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=FdnTxKHtmjhgTEdyKarbMFhom7Ly9Ja/TqPC98KyZTM=;
	b=f2Cu92qo0TDp2plHRgPVam3OcvVbC/9b/m01/IdDDuGFpKwpo92ECa/8qosZwhiD3wzA
	 7dYcyB/ek1mxHUxB1K55PYUtCYOl0qGtkBf2uPJcjP9vZmVAxRdbHOceZag+R8J4R4y25
	 VM9YibmEYK02YB9YjUiMrH/lWnN0uOITzx6vUU3aeSWzQNA7+dU6096QqJgvEjsMKwyEj
	 ZwgOFgLheCjYXkmpQVrQ1e+hVyDyaaTMobg7KuhX3vYSwyA9JW5p0Rz5T/8sTEUSy7+ZJ
	 vdx8afciCfPVg+PtBczo1bL5u5nIPKD3VYWUMCuyu2ZMVDMnlhT0PbEfe9lVd9OtO3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIF7zGdx;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A001606A334
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 17:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A001606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIF7zGdx
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1cd844d8719so264263c88.1
        for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 09:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045986; x=1798650786; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdnTxKHtmjhgTEdyKarbMFhom7Ly9Ja/TqPC98KyZTM=;
        b=QIF7zGdxt2tQbCPNkxO67Zl+Q5YXv5py74+fb76yYfSl5UiqqofHCOrmWkHUSg/hNN
         Nx04k3JRJ+HEuq7s6WelMKccCP0aSGYiDe0U2kZ2y1fjEt+3yz69xEDZG6/o7UaujCO4
         SXaOLu9c7So92F8RmiKq4ulKq/NXRfS8FnbqojJ7HCfKFsRfgPxa5wU7GaMCtMxoY539
         U61RHjEi2DUJkr+t0qHFsMvKesW+/I0BYo5MECjbRcDMCs9zoRMBoERbeEe4bfqX0Ooc
         Myglzp7j8+Ud9jDD8LgDSdksB2Xa/u3K1epLr6eaQLqtWvpB+ZcSQbiEWiSaAchkHtUo
         vPKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045986; x=1798650786;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FdnTxKHtmjhgTEdyKarbMFhom7Ly9Ja/TqPC98KyZTM=;
        b=izC4SGN1PAqAXhlopO7Pe71OgtwnjQIoSzXnjY2/rXZlv7xPlNOs5DIS2JF/ADpqYx
         w+b1LWejQLVvepBlv7VNdhoVdaPIgDnx4mCgafOae5k7O9AozBvT0mC7kduk0F+DYGnn
         GcCg47sMYTKpYzx5Ei5rHL5HCqoMl4pCv/hbDqeQUXlCf4bXVx9wKsBgMUrcXxtIZis4
         OaEottvQnh2EY2shtR2Bu3H+/+WB9F2fOTvzntlOvLy3hdWKL/l4jRYGuvir9ABlP37g
         JCne97o/lk4ZGPdyRLOI6ijptXUrX1+URkK/9qdsz4XmqR422OhL8XeUs6kLuCpHBob2
         qzmw==
X-Forwarded-Encrypted: i=1; AL+hErHrdy5qcdI8EMByvW+zaVyCYEqrzkH4yM3PSpDP5i/s1Bg/qsnyoPmNFctjkEEIG+7fLE9UXM4+cIVy@vger.kernel.org
X-Gm-Message-State: AB4q+uEcE/CEEDdXmsvAqBZJpyhofHiyY0VXTUhHwrfZt6svK2vAZ8rF
	+FUnAPaUhoZJmJ/r1r+TnK7er9loJO425wznuPVnxN8+7ALwZLH+YtEy
X-Gm-Gg: AZFdTZdGZogsZEvjztbVDqStpsK7xVHDQDJAIq5Y5hZEpK5/eqErUex6vebU65Cl+SP
	sc4Kw1nOxtvnH7VWXrycIGKWaoJ0ZoZO/qOlRlI4ybWiTAC1xG1tBCNRKuKkAvQZnK/9dR/IoVz
	hZBFgOEa6XImaGbk8j/R3KLSyNLj/UaYv5Y4MAkPhqqok2SgwzsJ4JJyPTqjylaN9SzVM5Zr4Gf
	rNN6+58wxgUI3waKAAC0q5sqBpH7JiKgo8Mjk0zhcVOF1F8DRzxd7vlxvWzT700BoXP/VldX5T8
	AI0yv0dJtW2zgDU399nGdbygGiczxZIYeG6xu0/h46W2YKONwBy/3kUoEalBOl+Dkiuds7u6J5p
	usBnyW+K+RpbmG3LDtr9zAP1oupv5O8UxtWaP/xfg2wcb98aNZbLkuGHzQIfssGLYYGCV1BjNhM
	s142eZbspd1Zs/Yj5BiqNcvwYlG0aWXNDr0VmFCKPj1mBNeqyyFb6rVtx1CXARPLYJ5jAK1FOZD
	p8Xyh6qIQqZaY3Q4L7Kcst/sEEO860A9MYJ3LQbS/REUS3ix4CsV4SkuCS8GEdKVdjLcy2Agis2
	agHtcHHpqmCu9xegz5x3DdtPujYtxegieooZgoqiBICdaklZbqL6aWT9vZxf64j7JW9sbcFAtGx
	keELsf6BMFGq8QrWP1mhh6Ljgkm0hHH3dv95QegHWurSnG1gWlD2ICeG85PFaK8gMY1Fr1WNzeI
	c=
X-Received: by 2002:a05:701b:53:10b0:1b6:2eff:951 with SMTP id a92af1059eb24-1c9b71329c7mr5853145c88.19.1798045986076;
        Wed, 23 Dec 2026 09:13:06 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm41582125c88.12.2026.12.23.09.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:13:05 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: D. Wythe <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>,
 linux-rdma <linux-rdma@vger.kernel.org>,
 linux-s390 <linux-s390@vger.kernel.org>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, netdev <netdev@vger.kernel.org>,
 linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 01:13:02 +0800
Message-ID: <179804598243.14107.13184745656134319779@mail.gmail.com>
In-Reply-To: <179804542085.3287.8006338285816503365@kernel.org>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
 <179804542085.3287.8006338285816503365@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============1394697210443315069=="

--===============1394697210443315069==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi,

Thanks for the note. The missing information:

- How it was discovered: found during a source-code audit of net/smc
  (static review of smc_cdc_msg_validate() and link lifetime handling),
  not from a production report or syzbot.

- Triggered or theoretical: triggered in a local QEMU/KVM guest on Linux
  7.4.0-rc7 with KASAN enabled. A custom AF_SMC PoC establishes an SMC-R
  connection with two links, uses a userspace tap relay to rewrite a
  link1 TEST_LINK_V2 RoCEv2 packet into a CDC SEND with
  failover_validation=1/seqno=1/token=2, and closes the victim socket.
  smc_cdc_msg_validate() then sets conn->lnk = link1 without proper
  refcounting, link1 is torn down while its QP/receive path is still
  active, and a subsequent SEND causes:

  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:smc_wr_rx_tasklet_fn+0x326/0x9c0
  Kernel panic - not syncing: Fatal exception in interrupt

  With the patch applied, the same PoC completes without the divide
  error/panic.

The trimmed reproduction log with the crash trace is attached
(smc1-repro.log).

Thanks,
Ruofan

--===============1394697210443315069==
Content-Type: text/plain
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smc1-repro.log"
MIME-Version: 1.0

WyAgICAwLjAwMDAwMF0gTGludXggdmVyc2lvbiA3LjQuMC1yYzcgKHpodXJ1b2Zhbi56cmZAY29k
ZXNjYW5uZXItY29tbW9uMDExMTYxMTIwMDM5LmVhMTM0KSAoZ2NjIChHQ0MpIDEwLjIuMSAyMDIw
MDgyNSAoQWxpYmFiYSAxMC4yLjEtMy45IDIuMzIpLCBHTlUgbGQgdmVyc2lvbiAyLjM1LTEyLjMu
YWw4KSAjNyBTTVAgUFJFRU1QVF9EWU5BTUlDIFdlZCBEZWMgMjMgMTc6NTY6NDIgQ1NUIDIwMjYK
WyAgICAwLjAwMDAwMF0gQ29tbWFuZCBsaW5lOiBjb25zb2xlPXR0eVMwIHBhbmljPTEgbm9rYXNs
ciBvb3BzPXBhbmljIAouLi4KVEFSR0VUX0JfUzJDX1RFU1RMSU5LIHBzbj0xNjc1MjY0MSBsZW49
MTAyIGljcmM9T0sgY2FsYz0zZTkyMDM0NyBhY3Q9M2U5MjAzNDcKTVVUQVRFRF9URVNUTElOS19U
T19DREMgdG9rZW49MiBzZXFubz0xIGZhaWxvdmVyX3ZhbGlkYXRpb249MSBwc249MTY3NTI2NDEg
ZHFwbj0weDExClBLVCBCX0MyUyBsZW49MTAyIG9wPTB4MDQgZHFwbj0weDExIHBzbj0xMjQ3OTM0
MyBzbWN0eXBlPTB4Mjcgc21jbGVuPTQ0IGljcmM9T0sgY2FsYz04OTFlZGY1OCBhY3Q9ODkxZWRm
NTgKUEtUIEJfUzJDIGxlbj02MiBvcD0weDExIGRxcG49MHgxMSBwc249MTI0NzkzNDMgc21jdHlw
ZT0weDFmIHNtY2xlbj00IGljcmM9T0sgY2FsYz1hZTExZWQ2MSBhY3Q9YWUxMWVkNjEKUEtUIEJf
QzJTIGxlbj02MiBvcD0weDExIGRxcG49MHgxMSBwc249MTY3NTI2NDEgc21jdHlwZT0weDFmIHNt
Y2xlbj00IGljcmM9T0sgY2FsYz0wNzI4MzZmNSBhY3Q9MDcyODM2ZjUKUEtUIEJfUzJDIGxlbj0x
MDIgb3A9MHgwNCBkcXBuPTB4MTEgcHNuPTE2NzUyNjQyIHNtY3R5cGU9MHgyNyBzbWNsZW49NDQg
aWNyYz1PSyBjYWxjPTkzZGNmNTI3IGFjdD05M2RjZjUyNwpQS1QgQl9DMlMgbGVuPTEwMiBvcD0w
eDA0IGRxcG49MHgxMSBwc249MTI0NzkzNDQgc21jdHlwZT0weGZlIHNtY2xlbj00NCBpY3JjPU9L
IGNhbGM9ODIzY2QxNWMgYWN0PTgyM2NkMTVjClBLVCBCX1MyQyBsZW49NjIgb3A9MHgxMSBkcXBu
PTB4MTEgcHNuPTEyNDc5MzQ0IHNtY3R5cGU9MHgxZiBzbWNsZW49NCBpY3JjPU9LIGNhbGM9YTZi
NGNhZjYgYWN0PWE2YjRjYWY2ClBLVCBCX0MyUyBsZW49NjIgb3A9MHgxMSBkcXBuPTB4MTEgcHNu
PTE2NzUyNjQyIHNtY3R5cGU9MHgxZiBzbWNsZW49NCBpY3JjPU9LIGNhbGM9ZDZkYTU0NTYgYWN0
PWQ2ZGE1NDU2ClNFTkRJTkdfQ0xPU0VfQ01EX1ZJQ1RJTQpbQ0xJXSBjbG9zZSBjbWQgcnI9MSBj
bWQ9QwpbQ0xJXSBjbG9zZWQgdmljdGltIHNvY2tldApDVEwgdHlwZT0yIGE9MCBiPTAKWyAgICA0
LjI3ODkwN10gT29wczogZGl2aWRlIGVycm9yOiAwMDAwIFsjMV0gU01QIEtBU0FOIE5PUFRJClsg
ICAgNC4yNzkyOTldIENQVTogMCBVSUQ6IDAgUElEOiAzNyBDb21tOiBrd29ya2VyL3U5OjEgTm90
IHRhaW50ZWQgNy40LjAtcmM3ICM3IFBSRUVNUFQobGF6eSkgClsgICAgNC4yNzk4MjNdIEhhcmR3
YXJlIG5hbWU6IFJlZCBIYXQgS1ZNLCBCSU9TIDEuMTYuMC00LmFsOCAwNC8wMS8yMDE0ClsgICAg
NC4yODAyMjNdIFdvcmtxdWV1ZTogcnhlX3dxIGRvX3dvcmsKWyAgICA0LjI4MDUwN10gUklQOiAw
MDEwOnNtY193cl9yeF90YXNrbGV0X2ZuKzB4MzI2LzB4OWMwClsgICAgNC4yODA4NjFdIENvZGU6
IDAyIDAwIDAwIDQ4IDg5IGZhIDQ4IGMxIGVhIDAzIDBmIGI2IDE0IDFhIDg0IGQyIDc0IDA5IDgw
IGZhIDAzIDBmIDhlIGVlIDA0IDAwIDAwIDhiIDhkIDYwIDAyIDAwIDAwIDMxIGQyIDQ4IDhkIGJk
IDIwIDAyIDAwIDAwIDw0OD4gZjcgZjEgNDggODkgZjggNDggYzEgZTggMDMgODAgM2MgMTggMDAg
MGYgODUgYjcgMDQgMDAgMDAgNDggOGQKWyAgICA0LjI4MjAxM10gUlNQOiAwMDE4OmZmMTEwMDAw
NmM4MDhhZDAgRUZMQUdTOiAwMDAxMDI0NgpbICAgIDQuMjgyMzUxXSBSQVg6IDAwMDAwMDAwMDAw
MDAwMDQgUkJYOiBkZmZmZmMwMDAwMDAwMDAwIFJDWDogMDAwMDAwMDAwMDAwMDAwMApbICAgIDQu
MjgyODA5XSBSRFg6IDAwMDAwMDAwMDAwMDAwMDAgUlNJOiAwMDAwMDAwMDAwMDAwMjQ2IFJESTog
ZmYxMTAwMDAxMTIzOGFhMApbICAgIDQuMjgzMjY0XSBSQlA6IGZmMTEwMDAwMTEyMzg4ODAgUjA4
OiAwMDAwMDAwMDAwMDAwMDAxIFIwOTogZmZlMjFjMDAwZDkwMTE0NwpbICAgIDQuMjgzNzE2XSBS
MTA6IDAwMDAwMDAwMDAwMDAwMDMgUjExOiBmZjExMDAwMDZjODA4ZmY4IFIxMjogZmYxMTAwMDAx
MTIzODg4MApbICAgIDQuMjg0MTY4XSBSMTM6IDAwMDAwMDAwMDAwMDAwMDQgUjE0OiBmZjExMDAw
MDExMGU5MTA4IFIxNTogZmYxMTAwMDA2YzgwOGI2OApbICAgIDQuMjg0NjU2XSBGUzogIDAwMDAw
MDAwMDAwMDAwMDAoMDAwMCkgR1M6ZmYxMTAwMDBlMmEyZTAwMCgwMDAwKSBrbmxHUzowMDAwMDAw
MDAwMDAwMDAwClsgICAgNC4yODUyMTldIENTOiAgMDAxMCBEUzogMDAwMCBFUzogMDAwMCBDUjA6
IDAwMDAwMDAwODAwNTAwMzMKWyAgICA0LjI4NTYxOV0gQ1IyOiAwMDAwMDAwMDAwNGMzMzk0IENS
MzogMDAwMDAwMDAwZmM0NjAwMSBDUjQ6IDAwMDAwMDAwMDA3NzFlZjAKWyAgICA0LjI4NjA3M10g
UEtSVTogNTU1NTU1NTQKWyAgICA0LjI4NjI1OF0gQ2FsbCBUcmFjZToKWyAgICA0LjI4NjQyNl0g
IDxJUlE+ClsgICAgNC4yODY1NjhdICA/IF9fcGZ4X3NtY193cl9yeF90YXNrbGV0X2ZuKzB4MTAv
MHgxMApbICAgIDQuMjg2ODg3XSAgPyB0cnlpbmNfbm9kZV9ucl9hY3RpdmUrMHhkZS8weDE1MApb
ICAgIDQuMjg3MjA0XSAgPyBfX3BmeF90cnlfdG9fd2FrZV91cCsweDEwLzB4MTAKWyAgICA0LjI4
NzUwMl0gID8gX19wZnhfd2FrZV91cF9iaXQrMHgxMC8weDEwClsgICAgNC4yODc3NjhdICA/IHNl
cmlhbDgyNTBfZGVmYXVsdF9oYW5kbGVfaXJxKzB4N2IvMHgxNDAKWyAgICA0LjI4ODEyMF0gID8g
c2VyaWFsODI1MF9pbnRlcnJ1cHQrMHgxMDIvMHgxNjAKWyAgICA0LjI4ODQxN10gIHRhc2tsZXRf
YWN0aW9uX2NvbW1vbisweDFmZS8weDdhMApbICAgIDQuMjg4NzA3XSAgPyBoYW5kbGVfaXJxX2V2
ZW50KzB4MTBkLzB4MWMwClsgICAgNC4yODg5NzldICBoYW5kbGVfc29mdGlycXMrMHgxY2EvMHg2
MjAKWyAgICA0LjI4OTI0NF0gIGRvX3NvZnRpcnErMHgzZi8weDYwClsgICAgNC4yODk0NjJdICA8
L0lSUT4KWyAgICA0LjI4OTYwNl0gIDxUQVNLPgpbICAgIDQuMjg5NzUwXSAgX19sb2NhbF9iaF9l
bmFibGVfaXArMHg2Ni8weDgwClsgICAgNC4yOTAwMTddICBfX2FsbG9jX3NrYisweDc0ZC8weDhi
MApbICAgIDQuMjkwMjY4XSAgPyBfcmF3X3NwaW5fbG9ja19pcnFzYXZlKzB4ODYvMHhlMApbICAg
IDQuMjkwNTY3XSAgPyBfX3BmeF9fX2FsbG9jX3NrYisweDEwLzB4MTAKWyAgICA0LjI5MDgzMF0g
ID8gX3Jhd19yZWFkX3VubG9ja19pcnFyZXN0b3JlKzB4MTYvMHg1MApbICAgIDQuMjkxMTQ1XSAg
cnhlX2luaXRfcGFja2V0KzB4MTY1LzB4NjcwClsgICAgNC4yOTE0MDRdICBwcmVwYXJlX2Fja19w
YWNrZXQrMHhiZC8weDg5MApbICAgIDQuMjkxNjcyXSAgcnhlX3JlY2VpdmVyKzB4Mjc3My8weDg4
ODAKWyAgICA0LjI5MTkyMF0gID8gdXBkYXRlX2Nmc19ycV9sb2FkX2F2ZysweDVhLzB4NTcwClsg
ICAgNC4yOTIyMjFdICA/IF9fcGZ4X3J4ZV9yZWNlaXZlcisweDEwLzB4MTAKWyAgICA0LjI5MjQ4
OF0gID8gX3Jhd19zcGluX2xvY2srMHg4MC8weGUwClsgICAgNC4yOTI3MzZdICA/IF9fcGZ4X19y
YXdfc3Bpbl9sb2NrKzB4MTAvMHgxMApbICAgIDQuMjkzMDE2XSAgPyBfX3BmeF91cGRhdGVfc2Ur
MHgxMC8weDEwClsgICAgNC4yOTMyNzVdICA/IHJhd19zcGluX3JxX2xvY2tfbmVzdGVkKzB4MTUv
MHgzMApbICAgIDQuMjkzNTc1XSAgPyBwaWNrX3Rhc2tfZmFpcisweGNlMy8weDE5YjAKWyAgICA0
LjI5MzgzOF0gID8gX19wZnhfX3Jhd19zcGluX2xvY2tfaXJxc2F2ZSsweDEwLzB4MTAKWyAgICA0
LjI5NDE1N10gID8gX19wZnhfX3Jhd19zcGluX2xvY2tfaXJxc2F2ZSsweDEwLzB4MTAKWyAgICA0
LjI5NDQ3OV0gID8gaHJ0aW1lcl9zdGFydF9yYW5nZV9ucysweGE3LzB4MjYwClsgICAgNC4yOTQ3
ODddICA/IF9fcGZ4X3J4ZV9yZWNlaXZlcisweDEwLzB4MTAKWyAgICA0LjI5NTA1NV0gIGRvX3dv
cmsrMHgxNDMvMHg0NzAKWyAgICA0LjI5NTI3MV0gIHByb2Nlc3Nfb25lX3dvcmsrMHg3MDMvMHgx
MTEwClsgICAgNC4yOTU1MzldICA/IG1vdmVfbGlua2VkX3dvcmtzKzB4MTI1LzB4MmEwClsgICAg
NC4yOTU4MTVdICA/IF9fcGZ4X3Byb2Nlc3Nfb25lX3dvcmsrMHgxMC8weDEwClsgICAgNC4yOTYx
MDVdICA/IF9yYXdfc3Bpbl9sb2NrX2lycSsweDgxLzB4ZTAKWyAgICA0LjI5NjM3Nl0gID8gX19w
ZnhfZG9fd29yaysweDEwLzB4MTAKWyAgICA0LjI5NjYyM10gID8gYXNzaWduX3dvcmsrMHgxMWQv
MHgzZTAKWyAgICA0LjI5Njg2Nl0gIHdvcmtlcl90aHJlYWQrMHg0YjcvMHhiMzAKWyAgICA0LjI5
NzExMF0gID8gX19rdGhyZWFkX3BhcmttZSsweDk1LzB4MTgwClsgICAgNC4yOTczODJdICA/IF9f
cGZ4X3dvcmtlcl90aHJlYWQrMHgxMC8weDEwClsgICAgNC4yOTc2NjNdICBrdGhyZWFkKzB4MmU4
LzB4M2MwClsgICAgNC4yOTc4ODNdICA/IF9fcGZ4X2t0aHJlYWQrMHgxMC8weDEwClsgICAgNC4y
OTgxMzFdICByZXRfZnJvbV9mb3JrKzB4M2IzLzB4NjMwClsgICAgNC4yOTgzODldICA/IF9fcGZ4
X3JldF9mcm9tX2ZvcmsrMHgxMC8weDEwClsgICAgNC4yOTg2NzBdICA/IF9fcGZ4X2t0aHJlYWQr
MHgxMC8weDEwClsgICAgNC4yOTg5MTZdICA/IF9fc3dpdGNoX3RvKzB4NTNjLzB4ZGMwClsgICAg
NC4yOTkxNjldICA/IF9fcGZ4X2t0aHJlYWQrMHgxMC8weDEwClsgICAgNC4yOTk0MTldICByZXRf
ZnJvbV9mb3JrX2FzbSsweDFhLzB4MzAKWyAgICA0LjI5OTY4MV0gIDwvVEFTSz4KWyAgICA0LjI5
OTgzMl0gTW9kdWxlcyBsaW5rZWQgaW46CklOSkVDVDJfTElOSzFfU0VORCBkcXBuPTB4MTEgbGFz
dF9mb3J3YXJkZWRfcHNuPTE2NzUyNjQyIG5leHRfcHNuPTE2NzUyNjQzIGxlbj0xMDIgd3JpdGU9
MTAyIGVycm5vPTAKWyAgICA0LjMwMDY2OV0gLS0tWyBlbmQgdHJhY2UgMDAwMDAwMDAwMDAwMDAw
MCBdLS0tClsgICAgNC4zMDA5NjldIFJJUDogMDAxMDpzbWNfd3JfcnhfdGFza2xldF9mbisweDMy
Ni8weDljMApbICAgIDQuMzAwOTcyXSBDb2RlOiAwMiAwMCAwMCA0OCA4OSBmYSA0OCBjMSBlYSAw
MyAwZiBiNiAxNCAxYSA4NCBkMiA3NCAwOSA4MCBmYSAwMyAwZiA4ZSBlZSAwNCAwMCAwMCA4YiA4
ZCA2MCAwMiAwMCAwMCAzMSBkMiA0OCA4ZCBiZCAyMCAwMiAwMCAwMCA8NDg+IGY3IGYxIDQ4IDg5
IGY4IDQ4IGMxIGU4IDAzIDgwIDNjIDE4IDAwIDBmIDg1IGI3IDA0IDAwIDAwIDQ4IDhkClsgICAg
NC4zMDA5NzRdIFJTUDogMDAxODpmZjExMDAwMDZjODA4YWQwIEVGTEFHUzogMDAwMTAyNDYKWyAg
ICA0LjMwMDk3NV0gUkFYOiAwMDAwMDAwMDAwMDAwMDA0IFJCWDogZGZmZmZjMDAwMDAwMDAwMCBS
Q1g6IDAwMDAwMDAwMDAwMDAwMDAKWyAgICA0LjMwMDk4M10gUkRYOiAwMDAwMDAwMDAwMDAwMDAw
IFJTSTogMDAwMDAwMDAwMDAwMDI0NiBSREk6IGZmMTEwMDAwMTEyMzhhYTAKWyAgICA0LjMwMDk4
NF0gUkJQOiBmZjExMDAwMDExMjM4ODgwIFIwODogMDAwMDAwMDAwMDAwMDAwMSBSMDk6IGZmZTIx
YzAwMGQ5MDExNDcKWyAgICA0LjMwMDk4NV0gUjEwOiAwMDAwMDAwMDAwMDAwMDAzIFIxMTogZmYx
MTAwMDA2YzgwOGZmOCBSMTI6IGZmMTEwMDAwMTEyMzg4ODAKWyAgICA0LjMwMDk5Ml0gUjEzOiAw
MDAwMDAwMDAwMDAwMDA0IFIxNDogZmYxMTAwMDAxMTBlOTEwOCBSMTU6IGZmMTEwMDAwNmM4MDhi
NjgKWyAgICA0LjMwMDk5M10gRlM6ICAwMDAwMDAwMDAwMDAwMDAwKDAwMDApIEdTOmZmMTEwMDAw
ZTJhMmUwMDAoMDAwMCkga25sR1M6MDAwMDAwMDAwMDAwMDAwMApbICAgIDQuMzAwOTk2XSBDUzog
IDAwMTAgRFM6IDAwMDAgRVM6IDAwMDAgQ1IwOiAwMDAwMDAwMDgwMDUwMDMzClsgICAgNC4zMDA5
OTddIENSMjogMDAwMDAwMDAwMDRjMzM5NCBDUjM6IDAwMDAwMDAwMGZjNDYwMDEgQ1I0OiAwMDAw
MDAwMDAwNzcxZWYwClsgICAgNC4zMDA5OThdIFBLUlU6IDU1NTU1NTU0ClsgICAgNC4zMDEwMDBd
IEtlcm5lbCBwYW5pYyAtIG5vdCBzeW5jaW5nOiBGYXRhbCBleGNlcHRpb24gaW4gaW50ZXJydXB0
ClsgICAgNC4zMDY5ODNdIEtlcm5lbCBPZmZzZXQ6IGRpc2FibGVkClsgICAgNC4zMDcyMTRdIFJl
Ym9vdGluZyBpbiAxIHNlY29uZHMuLgo=

--===============1394697210443315069==--
