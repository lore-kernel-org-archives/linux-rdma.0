Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834363;
	b=iRqltk1AWmNZ+em4z7WMm1M9iLR6fL7sgMx4QZJmuly8t6qxZQWTg0DOGrLvd1xZXZzo
	 5Fw/xrR/I1mFN4Ee6FvvRFTMbwZ3FLujAbWeCVieXIvmi44Nzhkbw5qpAFryy9Qy/bwEf
	 HTO3OgM4Ko4jJ3D1B4w/0Rj+H9Xccd5krH81jGXrKMK3uYpGK137f2t5cRPrYN9VDcKsL
	 +DwyKq0Czq+W/UENLsYSzBfQM6Tlb/oBfUy+79dPyZaBHYr1EgdgmsGDEJABsKli+ieqs
	 Ckkx75orhoGnArxc8VvieAg7KGj4/QdWPazrbxJ0Y+L0QtoGeM3e/wqU0VkAQjE/NrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QsgdTWL3jMtSmQcw4EORrOWaifVO+OcoE9RZ6GGtvWA=;
	b=fsbRj7P7AcvPZBQuaXT7ZJoJVKwB/fG3Gd1NjTRptTOvR4P0YlBxjoKhv9PBzBggno6K
	 /7L6F3Oub4/zCe4O/WKVKviGbh91xwODGLKGTbkV0n4k86o5nEBI6Tf5hG6UMMXrOl0Jy
	 66MC5eRpjxsGxhdnqjQVMOFSgoGrqvgOi/2izG1mBHllOU0SOwQ2KciaFcL9yDJh8qBzc
	 h6FuydyxzFbJKcSzHVR5vMvdzzC1r5DwIAeGyUYvoCG2gaiLtAWcokrgEfKq55gpICQCx
	 iHu5xAYUqwfMHQsdtfh9XM73OyWQItp8wTb6yQvE3OJOzubqSUaQfAhYH9lUvXvzosA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmS99qJQ;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5F5606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 06:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmS99qJQ
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1521c45a248so2167630c88.0
        for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 22:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834362; x=1798439162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsgdTWL3jMtSmQcw4EORrOWaifVO+OcoE9RZ6GGtvWA=;
        b=hmS99qJQ/+qczt3DBOMA4sDz6zpa2xWx4Vo5cn8ZD5XW8Sg8VoVFtVThcTuQrQDblB
         Uln0Uh+yLFZd+qeesHcjTiLmaUPD8/wAN+PE2TeTfG8+11QIrQPbHd5M8NGFieZqnILz
         O6x09WIp6Ge7GDM+7GDdZCMQITNHI0wIx6u6+CIAaW+EUnPMa1nnRvgkJZOrpyuTJCEm
         4qUoCIubdU4+ScbXYxYn8DONs9Ftm7XAm2DbfjZhvXN/gBmHaENai9bBUD5Yz0WtszHs
         tGtvIVwrRKroLOPKZg50OxMa+Y7cKr+VryIX1b48FUg4hwErnWT/kcXLf1fPRhsAp9or
         svhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834362; x=1798439162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QsgdTWL3jMtSmQcw4EORrOWaifVO+OcoE9RZ6GGtvWA=;
        b=GstFdTEwV8geHLtZCXYmJSbfubV4RmX7cLPZYuLe/YgM96s4uJR1J8gmZiP7Pe+q8C
         3BTOOKNF+s6mTgsMolHafD31Br/APtRvSvfOW08vKcMKgphRtcuHTcZ3r0Xgh8Yw1NbS
         PCm1FgPcP4xvvRHm71ZOgZmqpKgCxchxPguQY+PJVgvg+ph867/fdZdbcbjNkO+PaHak
         rTEviQmHkbnmUAxWcFeD1Cu7kaI/uuFBp9hKxNBWo3ThrhrpvMRVYhoJtyRfYCm5iOR9
         kS9D5L1cKlybqTDtUO5bQLIM32XfQRfTLLvKoFgLL2tYzS5I6LY/XPD6Syr5p/0n8Z/o
         U2mg==
X-Forwarded-Encrypted: i=1; AL+hErGyLboIKsnFsW1N4q5qyppujGvGwPzWyd2alsoktuTb1dYO2z4POgkJWIvGe/wDVroJxfVIrkWW6jRK@vger.kernel.org
X-Gm-Message-State: AB4q+uEeo7oYReY9bxsXG85ofy3q/0iFd2jaqK/k9FwtTLOAITeNeb1j
	jXVdzh8/Re3+e+HieIYUZdWvxGCkHUJ1UiQKzpXMMprwqDIVd/PsKlI3
X-Gm-Gg: AZFdTZc+zuT9Y665jFy82238CZLcfTQ7S1Xh+1k1IiaN4pZcxxjfdRYvig+08xCeL02
	CUkl3mRjUSZXVULn1dBgoA03oYq//VlaTxUFOYRX4SHxPytFRI+9w7iouS3tdAI20jkJKuNMbvr
	3wrjwF0WCvyZRt/WwOFhwttkED7iuTexPVgN2HHtzrZCbmVOMRtvFrcO9vx5iD0ypmS920SYg8v
	b6cAIwrxiZkRr4VpLk+JSZvW1nDcsQ4reFSuR5lOq5uCYFhnogx1QKBg+Hg/eSrNJWKEcx13rZj
	wVAC01CwkLLWNopWDSQOlMYfKAtSY3z3+U1FHMOycSihcoHPIH4/Wa4usKBYX6CnZcTx49NYztR
	ROq97PfEaKwYzvFtzoYsOiCaOnUlZpKROJjEciXv+FQzB7zkDv2EldLK1DleqFPtJjk+UnMmlbB
	Le3GP5UACBA+4X+gAVEPF94UvdeYuXLzMELh0coH6etmiR8NlQZtz4m5ej+P5Cig7Btd/uVwM5S
	P4PtKNOQJ5GQr+QrG+8ZeLgghBVwGAB2/ywtn0C3HTmPj6CNDwqyOzpdlt14jxo+n8julqYrEVy
	ppoGpTccXOCb6xYQARh7Ln0vkpVw005WuZ6/0D7pBfkI/g0CoLPWBiisNRzN/VbvRfxRvJYS/uZ
	Y/w==
X-Received: by 2002:a05:701a:814c:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c1c1a16d30mr5743289c88.9.1797834361677;
        Sun, 20 Dec 2026 22:26:01 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm20819715c88.13.2026.12.20.22.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:26:01 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] RDMA/mad: Wait for the CQ work before destroying the MAD QPs
Date: Mon, 21 Dec 2026 06:25:47 +0000
Message-ID: <20261221062547.894540-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217123922.GU32164@unreal>
References: <20261214170657.977974-1-zhangjiayi1014@gmail.com> <20261217123922.GU32164@unreal>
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

On Thu, Dec 17, 2026 at 02:39:22PM +0200, Leon Romanovsky wrote:
> On Mon, Dec 14, 2026 at 05:06:57PM +0000, Jiayi Zhang wrote:
> > When an RDMA device is removed, ib_mad_port_close() destroys the MAD
> > QPs before it frees the CQ. The CQ work is only stopped in ib_free_cq(),
> > so a receive completion can still be handled in ib_mad_recv_done() at
> > that point.
[...]
> Why is this a MAD-layer fix rather than an RXE fix? RXE was expected to stop all
> activity at that point.

rxe does stop new work: rxe_flush_qps() moves the QPs to the error
state when the netdev goes away. The problem is a receive completion
that was polled before that. ib_mad_recv_done() handles it in the
core's CQ work, and at the end it reposts the receive buffer with
ib_post_recv() on the same QP. ib_mad_port_close() can destroy that QP
at the same time:

  CQ work                         ib_mad_port_close()
  ib_mad_recv_done()
    (successful completion)
                                  destroy_mad_qp()   /* frees the QP */
    ib_mad_post_receive_mads()
      ib_post_recv()              /* uses the freed QP */
                                  ib_free_cq()       /* stops the CQ work */

The flushed completions are not a problem, because ib_mad_recv_done()
returns early for them.

This is not specific to rxe. ib_destroy_qp_user() frees the ib_qp in
the core, so the same handler uses freed memory with any driver. On
rxe, WARN_ON_ONCE(!qp->valid) in rxe_post_recv() only makes it
visible. Commit 770b7d96cfff ("IB/mad: Fix use-after-free in ib mad
completion handling") fixed the same ordering problem for the PD in
2019. Its KASAN report, on mlx4, was also in
ib_mad_post_receive_mads(): CQ work was still running when the PD was
freed.

ib_free_cq() cannot simply be moved before destroy_mad_qp(), because it
warns and returns while QPs still use the CQ. So the patch cancels the
CQ work before the QPs are destroyed. If a helper in cq.c is preferred
over using cq->work in mad.c, a v2 can add one.

thanks,
Jiayi
