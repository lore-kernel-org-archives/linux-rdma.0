Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268030;
	b=XhXdsbg//l7kfZCN9y5IcHvAb2tI60yByRFC44Bhp4ODHuXI6mZdPJRkJta89rnh3fxB
	 v1xiBmPbWUfmF2zrzMe4kafJNRNsDHUWZc6OVDcFXopmfzrELA/aEk708NNg0fWOwCu7K
	 z9Mm7Q0qpkEd8uLSuZ5EHUWUazrwZw+t8PN72rHtTLWP08SgUrNb/zFeBEE8VMhvlE4qe
	 dMggBHIyTWvlswPsTPqrdDS00c6MJ0WpVNQQ5TyMWomT4bGmZnn7frn28lbe2IfjmW755
	 0IcWrdieTk5ob6kx5gDG75TtLmXIzORBerABAIvjsvBbzNNxZIm8X6tBVr+GyP4YpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HKIR0ffoXji+E7x3LOV9Y6J7uehjfpImSXs9QFKHi/Q=;
	b=s3oBWJyAlWyNwioutpU05j5kb+f9bPlavCAgM2tgI0Un2vmoDD2lgyqPtWHxt8BWYp4L
	 Ug959FL/PyaOJj+BAacY5E5EYLC+znvDJ52zD+756vSdHVCiFkfMdBV9XjXL40ejNGhz4
	 3uB4p8XPovsv1fHRlXkYNFokwj+OdwawpSEQoVbSMGJ9XMn+5lb9ofZOOcXdTHKOzRpXr
	 TYPljsjjOJyw49gVZZTkXHVhJmAKLLkd4VcWrP9vLL5hdPrivSzcuQGRePHc1xeHIBhAU
	 cx+6UzhsbMeUtXnRNYTjlcN0GGGdHufy7HZfExtRFLQvqrc3YO9j8JvI8ltiUuI0RIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuoW54j1;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC8B606A684
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 17:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC8B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuoW54j1
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38752b8f3c5so1060777eec.0
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 09:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268027; x=1797872827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKIR0ffoXji+E7x3LOV9Y6J7uehjfpImSXs9QFKHi/Q=;
        b=JuoW54j1tpnKO5brlb1sgE+l8Pn8BGz2Aqp0cE1NBgMDbPz1M6q8zPJiBDCumAj2H8
         R8Nt6tz9XIbQrCxJvFU4Q9zFZwm8BYuRL/b33eWX5XuwnxSIVq5MYz/OeXHpni8S85o7
         ffyVdaZOqQsto8zqzYcJDOtQndruC/KNRgeBi6bYwndH0wu3GzVkylmj9w11mNOE3j1a
         oLmOYKJppfS9SeKVvNQMWVt+vwRsL50RSgeY18HDQX4stE6pmQPjRB4hSjV/wPA9o13b
         Q35xlBxH+Xi6HG5gh2g89uND2mtcw1xKGZ5aSmcxfohuMybAkgHvFHtjV5KRAUiv4ffY
         8isw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268027; x=1797872827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKIR0ffoXji+E7x3LOV9Y6J7uehjfpImSXs9QFKHi/Q=;
        b=x569JgZyUZSk08ANI26kkQEXF75riks5n11xItyeYsuXmqhUD5eA3Hxw5M1cIxpX/E
         mX9j41fwezpVpNhxbr3NOsVZVaTAtIgayiZKzmTqfcuduc2bzarKKqKweWLenNIq3wBw
         J86TgU34f9wF6qgcGKbyxJAEL8nPnIiVVEi9x6Cfc33R43G0Quw1t2ZJfQqsPLmEmby+
         Qxj4XfjhYJFDGXEdBMQNEd5qc3t4wOJgwOfameHN88u6BAfSXCGIA9vejlp90lMphlz+
         VTb79V1yEK/anWSxwjuTYusK+QUlzY9EE4UHRO6z7GYPxFk0Euw+8gPQZ32AtT+S/m6Y
         PjcQ==
X-Forwarded-Encrypted: i=1; AL+hErFqWtZho1q/SGZ0YDxh78hnZRAO87YkxfIL7VDKvvMLgiCkoZp/2qVjwDVRQV62hOJ71P+rUPC8zc1p@vger.kernel.org
X-Gm-Message-State: APuU4Z88jPhpzQgecs+7WR02IoYImw/IRwq+UBB6VlGC9EGr2Ax/uVwj
	VnienVsulTXkJ6GHn1Z07t/rg6uiuCz4HXDbqP4tulP9895YlMkscxNv
X-Gm-Gg: AZFdTZcn0e1PCxKNueQR8J2hhpWjDV4KvjEd6g9Cb/oqyO+MDXd2RcNzvDy3opiidct
	iO+cUD1NShFzkNB/nCaoNQTR5CsAEy1nQvrEKj6bcdHVUpq7SqXxZsGnPeXeOR+mhXR8u4lu4Ot
	2WyVSR9Mev+9nfWtROCJzxX2Cb6sInr8vMIs0UP1F3PkxijvvA3pt8xPb4RLN2zF8auvREjpyY7
	WDWqToGere2DKZD/OIsnjvNrtfFhez/+7VNE5vgRk2L7npn//rQ7SyooQ72y79l+0WgJiw4xP8K
	qsjf08klyKbr1rBRp5vDwKkR21AQwsRtlX6OfIWwRIq3A0IZs2zd/4xA23RuRezUOdTCAZq9yRD
	1OjjaoW0mzMMG0+UJkgs7eN6sYETAe6gFUhhYumyEZEea24rcC9DUwZpcQETekS8ZWXrCNRxzOe
	eLIUzeDPrJcqjN0DNuZrz0w0f1MkUwS5Et7cJKUbJn2ofsHDwqJTJpy1dZqP7ZnghWqa43UF5D3
	a2KlchNlU0282Dd6zidtHvnKG9RQKAlbk1tZSrrJr3r5/kGMRwlwyK7I1IzXbAlE0VZ3DeXY0za
	DLWHmHQx1EOkHxbeY4tLBKgqA/YNq3Y7dnZy4EI6cT73jgvp9r+JB3YE
X-Received: by 2002:a05:7300:2392:b0:389:9e26:4c7e with SMTP id 5a478bee46e88-389fc909031mr9720728eec.11.1797268026509;
        Mon, 14 Dec 2026 09:07:06 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm26441970eec.5.2026.12.14.09.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:07:06 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] RDMA/mad: Wait for the CQ work before destroying the MAD QPs
Date: Mon, 14 Dec 2026 17:06:57 +0000
Message-ID: <20261214170657.977974-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When an RDMA device is removed, ib_mad_port_close() destroys the MAD
QPs before it frees the CQ. The CQ work is only stopped in ib_free_cq(),
so a receive completion can still be handled in ib_mad_recv_done() at
that point. That function ends by posting the receive buffer again on
the QP, which has just been destroyed. On rxe this triggers the
WARN_ON_ONCE(!qp->valid) in rxe_post_recv():

  WARNING: drivers/infiniband/sw/rxe/rxe_verbs.c:1021 at rxe_post_recv+0x1fd/0x4d0
  Call Trace:
   ib_post_recv include/rdma/ib_verbs.h:4161 [inline]
   ib_mad_post_receive_mads+0x6ab/0xdb0 drivers/infiniband/core/mad.c:3013
   ib_mad_recv_done+0x2c90/0x3e60 drivers/infiniband/core/mad.c:2433
   __ib_process_cq+0x21d/0x5a0 drivers/infiniband/core/cq.c:110
   ib_cq_poll_work+0x51/0x150 drivers/infiniband/core/cq.c:183
   process_one_work kernel/workqueue.c:3507 [inline]

If the QP has already been freed, the post is a use-after-free. KASAN
reports it on rxe when a delay is added in ib_mad_recv_done().

The race comes from commit d53e11fdf053 ("IB/mad: use CQ abstraction").
Before it, completions were handled on port_priv->wq, which is
destroyed before the QPs. That change also added a port_list check at
the start of the completion handlers, but the check only stops
handlers that start after the port is removed from the list. A handler
that has already passed it is not waited for.

After the port is removed from the list and before the QPs are
destroyed, cancel the CQ work with cancel_work_sync(). It waits for a
handler that is still running, and later runs of the work return at
the port_list check. Do the same on the error path of
ib_mad_port_open(), where receive buffers may already be posted.

Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
Reported-by: syzbot+011761c424a36ac49794@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=011761c424a36ac49794
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report has no reproducer. Tested in QEMU with the KASAN
config from the report (MODVERSIONS and GENDWARFKSYMS turned off for
the local build) and a program that creates an rxe device on a dummy
interface through RDMA netlink, creates a listening ucma ID and 16
client IDs, resolves their addresses and routes, and then sends CONNECT
on all clients (each CM REQ is received on QP1 and handled in
ib_mad_recv_done()) while another thread deletes the rxe device after
0 to 3 ms, in a loop. A test-only mdelay(20) in ib_mad_recv_done()
right before the receive buffer is posted again widens the window:
  without this patch: in both runs, the first round hit a
    slab-use-after-free in ib_mad_post_receive_mads()
  with this patch:    40 rounds in 300 s (640 CONNECTs, an rxe device
    created and deleted in each round), no reports. A test-only message
    showed that in all 40 device removals the port was closed while a
    receive handler was running.

AI tools assisted with the analysis, the code and the changelog.

 drivers/infiniband/core/mad.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
index 8124e0b..79478b2 100644
--- a/drivers/infiniband/core/mad.c
+++ b/drivers/infiniband/core/mad.c
@@ -3306,6 +3306,8 @@ error9:
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	cancel_work_sync(&port_priv->cq->work);
+
 	destroy_workqueue(port_priv->wq);
 error8:
 	destroy_mad_qp(&port_priv->qp_info[1]);
@@ -3343,6 +3345,8 @@ static int ib_mad_port_close(struct ib_device *device, u32 port_num)
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	cancel_work_sync(&port_priv->cq->work);
+
 	destroy_workqueue(port_priv->wq);
 	destroy_mad_qp(&port_priv->qp_info[1]);
 	destroy_mad_qp(&port_priv->qp_info[0]);
-- 
2.53.0

