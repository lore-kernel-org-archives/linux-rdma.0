Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810461;
	b=ER4PUzCASyxILhGbG/TQvdqkjxpOZj1wu+vfYLA8t32OLCPFieSGE7Ibp8DV59lp5BgI
	 N5Mtgnw4hXQ/NoRQoBWwpG+fcLoyCKndQ47n0gjNNHk7HxyJ8ex6J30+uccbQOd0LcE+7
	 bXiI5+J65Xn2tdgCLNKzyvQNsTq8jirmvbjRgV8WxOGWedugl+NCchv6hPk450I0r3YAu
	 ykWFwK/tkVdQl+DJNGEDCRs6d00AbPUd9lxInahegNz/wVibsa4/FVirUyw12sjyoZavz
	 uahB3RLnEmBMVZBf4iucULHLlZ7s15oeaxDJWfAUhNPDpfaheKUQF6TqvFpmqMRohpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QXim03N1UuMWm9Rl26VyIP2x4/KemZutFrrSPB50DLk=;
	b=hClsHMOLuUJeBwVsnr71rD7iqhzFAq6YwYm+vLWIqChO/lbYd5LbFKnPQiNuv7pQiszn
	 DJ5y2H28JHbTejVTWpzk53qEbkrlWZABgWXhL1bvNDgo1D327keXtKK06jUA22kg7UTlm
	 MGn9cDJfTUVNcbAFv2h3H7xclIkBnxjFkXlwbp4//hALE7z1wb6ntVmXoCeQywqPhbPdK
	 Ofbi9wtMd9/y3IZ0jF01t+T7Syq6/LxaUmWx8FAeNLfLOmANJd1G+wrwFD9WWByEDoyvg
	 L/j5w6GpLVjGUdtdKdT444/UgE3dxhc1nykr8BqG+/RRzs+bvaAHmRUA9O/hP1J447w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjK2j2pt;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3D2606A32F
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 23:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD3D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hjK2j2pt
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9545d18b1bdso20369885a.0
        for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 15:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797810460; x=1798415260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QXim03N1UuMWm9Rl26VyIP2x4/KemZutFrrSPB50DLk=;
        b=hjK2j2ptVFVWClrY+ivk2KJbcMSWt7exVA3YtF+UeHjAovYzt9iznWG9sshMzJImdq
         E7MzDGSeNrVCYn5No2Et0Hg9Fb/DsEGHcqxoHWuhiT+3dEmXj1lfKlmvmgbdObFsy7L+
         ZRUD/waZVV/iJMD1B973unJCCOknThmtinX5EEgJM5rqJ4E6Jp0YIgtWZyOPLPNB2iBy
         uzatEOLeo7YU167rdhaRlYqfzQpd72JZFZ4hh8EwY8DRNAF5TpjHGeI//SysSjn3Txdd
         Pgz0KrcPefw+IGcOf8LOw6OBM2l8BSoi5XLShh2T9mXP471ru2HAxJJqzijHX4zaOzXZ
         rgqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810460; x=1798415260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QXim03N1UuMWm9Rl26VyIP2x4/KemZutFrrSPB50DLk=;
        b=cXXptiwTL38HBkpFTu1iOVdLdv+9kindItTUwYGZ7JR2u2+O8/SRFsTfhs7iYfEL/U
         tiHwcbqhyDp/XM9WeWBgRqUH1V8QTAZ3KJ0e0d72iFSN5c63hvwh//iAUPpQwHElrJ1e
         21oQYsS5q+3OgCh6g3nmWKHKjZVB0eGOnJWHNt84MD1kovskbU7XkqK/rcUilzGAJ6Qg
         GFIdofnkkU7ythdThZelxmhj0/UpYEHw/OuINwocXrdSMg/ptemZ0UdsHEjBlWbUtQlD
         Dnp/QXqVgBf9EwD/i/SNmch/B28U3zISYLyuUbzAS/Yq8hLYup2L1r4kzrVHXBAT2cIv
         wxHA==
X-Forwarded-Encrypted: i=1; AL+hErHim9xTzJJPdVyf+aZkBpJhPRgUemtSHTcW+f76Lm1Zsq+QCae5pi6z5jiomzq/9Vzjjvg2EWvPJjvm@vger.kernel.org
X-Gm-Message-State: AB4q+uGWRS3qvcx5kQkU3RYVoss/Ub5aKTOsby3fwN9868CV33nWbGXr
	5+qF4wwpbrRrv7HcPQj72Sh6hOC57Lj4+Qv7gy/yQzzDehD6b63hjqKZ
X-Gm-Gg: AZFdTZf2EuVHsVJ0iFk/atlRwdGMPAgVAu48x3U1IQ64yWhiM+9iiPaUmAa6xl/YS/I
	eeBD9yWgYJbaEYMSz1gubYTtWe+aov0iHV7AjFq4xl7Koa4ujjxcFMikUo5KkNmQQIzmGe6sIU/
	eloulToJu6jOTXGQ3Div1MrJ69vmUZ05NaYYosqNt9E277LGMM3Ze1qKblTvyQguNKBqiZRtDZX
	ff57HPPQ7DFOjzeDUZwR2JDTVFg+TwH3Zr6dfrvtZ/PR4Be3qM0tsRdSQf95bN+y8Ffk9nFTdLI
	UqXTJREhWzJ/4Gmwqc14/mm8AxbQ901J3ObU22Pqkp+48SzhjTRBZ+pjbZ1mEtxcuLHnZfN9nv3
	lRqls3RTWy/+yAI3C2+AaxNVaRsapChFMscofL7QWFIFv6Gve/AMQiHIcnrrUG6lXC+IAPNjVov
	zzSqtfG8dVnLkgpDeGFz/padCoT6DWjfwrplbTi4n1fZjEg7vbTBsXfn0XsXVnQ7E5MZM6rMy+T
	Eyapcm5sAh56t4uKKGNAvtD9KtdnSijQe/YVeQMZRLJCTIVt9/gKq+vbCSKyPpEYjtZb41XQoQH
	LOPhZWNYqeZEhUYa8kItkUI8JY/RSHBaWc/ik7HjpAF56FuP6BkFPy4BwHxWwxORvMbhz6yZp6B
	TZEad+XSk8HB8LgjuafK8qrWtK6Pi1L0/C9DQSLom0iNzR5XD2YMjKCTWJQ==
X-Received: by 2002:a05:620a:17a4:b0:954:10e9:d9b0 with SMTP id af79cd13be357-95410e9dbb5mr307723285a.23.1797810459653;
        Sun, 20 Dec 2026 15:47:39 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm426563085a.13.2026.12.20.15.47.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 15:47:39 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH rdma-next 0/3] RDMA/rxe: Fix a read that reports success without its data
Date: Sun, 20 Dec 2026 15:47:31 -0800
Message-Id: <20261220234734.16951-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit


A soft RoCE RDMA READ can complete with IB_WC_SUCCESS and byte_len set to
the whole transfer length while none of the data arrived.

The responder is the first half.  read_reply() leaves rdatm_res_state_new
before it sends the first packet of a read response, so when that send
fails the resource keeps the state of a response that is under way while
res->read.resid and res->cur_psn still describe the packet that was never
sent.  The next read request at that PSN is answered with a RDMA READ
RESPONSE MIDDLE packet carrying the PSN of the first packet.  Patch 1
chooses the opcode from the data that was sent instead.  It also keeps
the memory-region pointer NULL when resending the response of a zero-byte
read, which has no valid memory key to recheck; without that the same
failed send ends the read with a remote access error.

The requester is the second half.  check_ack() returns COMPST_ERROR for a
response packet that cannot start a response sequence without setting
wqe->status, so do_complete() reports the IB_WC_SUCCESS the work request
still carries and make_send_cqe() fills in the full byte_len.  Patch 2
returns COMPST_ERROR_RETRY there, so the requester can retry instead of
completing the read with the unchanged success status.

Six more paths of check_ack() return COMPST_ERROR with wqe->status
untouched, so a peer that answers a read or an atomic with a NAK
syndrome, a reserved AETH type or an unexpected opcode ends the work
request the same way.  Patch 3 sets IB_WC_FATAL_ERR on all of them, as
the one path of that function which already does.

Reproduced with rxe on a veth pair between two network namespaces, with an
nftables rule in the output hook of the server that drops the first packet
of every read response: a 64 KiB read completes with success and 0 of
65536 bytes.  With patches 1 and 2 it returns an RNR retry error after a
finite retry limit, or delivers all 65536 bytes once the rule is removed.
A zero-byte read also succeeds after the drop stops.  With 5% of the
read response packets dropped, rping finished 2 of 5 runs before and
5 of 5 after.  The paths of patch 3 were reached with a responder changed
for the test to answer a read with AETH_NAK_REM_ACC_ERR and a send with a
reserved AETH type: without the patch the read completes with success and
byte_len 65536 and rxe_comp.c:899 warns, with it both complete with a
fatal error.

Tested in arm64 QEMU with two rxe devices on a veth pair, with KASAN
and lockdep on and no report.
Found and written with the help of an AI coding assistant.
Yifan Feng (3):
  RDMA/rxe: Restart a read response whose first packet was not sent
  RDMA/rxe: Do not report success for a read whose data never arrived
  RDMA/rxe: Set a completion status on the remaining check_ack() errors

 drivers/infiniband/sw/rxe/rxe_comp.c | 17 +++++++++++++----
 drivers/infiniband/sw/rxe/rxe_resp.c | 22 ++++++++++++++--------
 2 files changed, 27 insertions(+), 12 deletions(-)


base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

