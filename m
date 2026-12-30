Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591877;
	b=PwErXg/cBVx6Vr/Wr0b21KvFeO61Z9OHISq3fOlrx67/YuiQiBLI8UqPRnawFIsxajAV
	 Epl9uNAMAobjbRpllSCMJmrDf8UaukEIwhe+lswu/PlZdZ+KWRePg7zNPoGpTuTxCttQ1
	 rLuUHMGR1zMMhIf8/dxW1hJPGnr2A0bgFVsP9fIYOuLMRS8ehqkaLLuMNoc8Byv3U4BND
	 uX0EhoJBhD5uMnnST0ATbmpUu3QfJQgo4QDiBbPJGKdzz26FYQB1a0K+R1GX/YU1O1XqC
	 AzxOeM3XEHtuTrn3pWxmu7OUdMN0C9QE0QJfoqgpYWX4Fel3dbwlTRbM8KwjtYAPagw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WrmtQtPuWqNzHLXlTRbG+nBknbbpPIuW+IuA1/wySis=;
	b=KMCEmD0qcAH6MWscJ3V9TrVwCdETJklICpHZ32Qi7pVQXBT8ACKKDHvvwOU4r1s73DkT
	 /GhIQvwHbKUYvQmYwkB4WM/j5YrejQCqJTVU52m2eXEtQu02h0anoaMsgV9gWjQW3GfYv
	 A57ZmIwVTOuQ2MhZH96j6CG5mDE77WVDqNbBNLpUZXKFjdjruHl/+hbWvDS4KVpnRwycK
	 AKCrl5TcbiE/neTvbJSe30Mr9ZjSF5uVbQSNOwoDPpHMPFSslcGLGCpUQzkg2qHS/PeGL
	 AH/GQFvanDkWCq94SjxqQToPmXzalUGups4o8eHmOkiU9UtuyBSXb2fzcu9gpXSThwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnTz5CjP;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 417D4606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 00:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 417D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnTz5CjP
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso4366201f8f.3
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 16:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591875; x=1799196675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WrmtQtPuWqNzHLXlTRbG+nBknbbpPIuW+IuA1/wySis=;
        b=pnTz5CjPMzu2oWZgwTNY7h/3qjrA1m+S2G2q7v0OCwocUqyInN/wM0yvSF7ybL4oet
         3Wf1KEJ+90XYA5TO9eyi+m6vZLqOZ2DGnJU7WXP+NMBNcWjxAXqlFQSyIx/M+/44aQnu
         NBCoa1DgzGtd3c1o6sPYoZ0fX57zTSC3uBXRZISqNEeeVJerWOeBKlp/5hOi19aVKYdD
         ELdcMFopDjciDOf3i2NGIDB6qzoTPEHtu/8VDRSMBtjeQ2IyHb2+N0hd16FrbynEZf3R
         WaCtyzxVNpQS/Ys57HcMMzy+lN+csnKADztMgbW867da6N9Xfn93fikh0V+hDqyys4gL
         OAUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591875; x=1799196675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WrmtQtPuWqNzHLXlTRbG+nBknbbpPIuW+IuA1/wySis=;
        b=qw66oEM7929KOqnWs506flCabqZgfutojWsLabapBAY6+obaID1pvk6Qyt+28H8mIr
         bRP2jDJzdSz8/J+pif29V/PBdIVFBCzESPSAIkGYHawhycCT2qh7WRpm4Vn0ViQVqZL4
         rPSeN2I/lcGC/pEN0md3vhVMb0HWRmrCH025FbQTCgZwu1C6VrIx0lPKwflDME3WoDnA
         2S3pAqR4nx3j5m0M0rRZ9/Xz6kfk19zoyAK+eWVRo+3QqesPcMD3Nhhwek8dX7zkN0Cy
         bvHGAUQ5p/ReNVgelhWEhX676En69yTOAu3rYiqF0J4FJONfhAucmuAiXxR2VdwS5Hs7
         xU0w==
X-Forwarded-Encrypted: i=1; AL+hErEXjMeGNdUciKRkQfhO7ftmSLxD6XRBGp2x5k+ayvtWytg3O29ZBOFHnTpq9aIcUEk3kg7w6Z/yxBl8@vger.kernel.org
X-Gm-Message-State: AB4q+uH49nQYD+6Yz/td4YMnLPYJwP7QzkJdRqv8NEfmWEzgqV3SkGu3
	3ZfrIhaucDwnTp3yH6e8h8HAqe2lvBz7MWz1s+EpZm4CCrrXbnzFx3Hx
X-Gm-Gg: AZFdTZcIbgsS6/Ye5/M8XybcNqZNKs9Trok6HpJTvcEtbl9Nv6KI5GB2vFZOdanC92o
	TQ+P8Z3vYOMaYuKUPlNUFl4Hv6MkVDeUikyW9IFotTzeOh2XqaFqFxNVAyR3kZJM21Zn4jHDbta
	7Y0PetzAzmomqLEPccViK/bUGXuERYIblWuhYgVDaUh3gN47mbB2btAl1cKiHXivY3MtPksmP0S
	K7Tu4mBTTxcTZmZUBrZsLPuQsY10d7ohbrCBx7bKOx3l05a763/fuEr6spV7hRHtGuM1CefDcba
	jXPu+mOYX95/IQvzMe3a0kEDjGHBYzD043qsaeBh7uJV/agB02x83uQByk3SQrwzp4/wTG2FteF
	NRb1CMusyU/OLFvY0okb9Kb0mpXiq3XEnXdoRePKQqkUFWNoK91sMuyjBoF7gbB5JRq4nqvcsWi
	G3Fq5d1JmWrqg5ADFJ2/pnR4RTwY6jOdYM2CaPe9l/+oljK/l1uVi+3Sor87tvu94AALPBgT0K0
	6Jawemf9A5AkyccuXfhj/R6RTZKuGyJ9DKlBKGo8x9J6IU7hk8yCXngC8mCu6X3I/1ZWd3eDzSj
	b/JbcXtSbmxKl5AfnlUooVKCE5xtJmbjn2FTWeeJAQbBLRi7J2BGwF2CwPNg8nQVjEjj+qaLqDj
	V
X-Received: by 2002:a05:6000:2305:b0:4f1:5167:9507 with SMTP id ffacd0b85a97d-4f151679554mr25202882f8f.53.1798591875448;
        Tue, 29 Dec 2026 16:51:15 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm67060547f8f.58.2026.12.29.16.51.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:51:14 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Sung Byeongchan <tjdqudcks0424@naver.com>
Cc: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH] RDMA/rxe: validate receive WQE cursor after snapshot
Date: Wed, 30 Dec 2026 03:48:25 +0300
Message-ID: <20261230004827.201610-1-sariorkunemin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261007063029.26073-1-tjdqudcks0424@naver.com>
References: <20261007063029.26073-1-tjdqudcks0424@naver.com>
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

On Wed, Oct 07, 2026 at 03:30:28PM +0900, Sung Byeongchan wrote:
> Validate the immutable snapshot before installing it in the responder.
> Require the copied num_sge to match the value used to size the copy and
> require cur_sge to name a populated SGE whenever residual data remains.

The bug is still present in rdma for-next (3e89eb91d9).

Since commit a4368022a3ac ("RDMA/rxe: Use validated num_sge in local
buffer"), the snapshot's num_sge is overwritten with the validated
value, so only the cursor is left. Would it be simpler to reset the
cursor after the copy, as post_one_recv() does for kernel QPs?

 	qp->resp.srq_wqe.wqe.dma.num_sge = num_sge;
+	qp->resp.srq_wqe.wqe.dma.cur_sge = 0;
+	qp->resp.srq_wqe.wqe.dma.sge_offset = 0;

A new receive WQE always starts at the first SGE, so userspace has no
valid reason to set these fields. There is no early return either, so
the SRQ is not left stuck and the error CQE path is unchanged, which
avoids both issues sashiko raised.

I can send this as a patch if that is preferred.

Thanks,
Orkun
