Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513559;
	b=SgTJ5gaR6oCbf7cLNaHozGjTG/SCmC2uBCbPoEHybfDmjXimv9N9Y3Zn04hTmHSZD0eF
	 qxtpgMt4pDc1HMh1Hq3w/3e6X/tOQTNYqPl+I4HZov0m0C2iHaCKOv4U0natVIPtuKJOP
	 pt5k8b/tvONcJ6jAkpOUwaQdkklFPKp0Sh31/dMXYEKKLvOH+9mTnj5yRaaSsEtGcUCoa
	 Mzz3pNKPmoAkCfYhHxaZCN8Gu8RTGV6jj5+OAicpjaj96HfnesZ9UMyPianda7Ve9qW4H
	 X+/OoGlp/fJuGMOE473Rliecy1trDzWXfm9f4GbhXuFa/MKZYWs0aFvUWW5b2JhU7fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6CI3tKjX44sadX5Tun6q4UDOB/L2gSbsRd2XcFc3phU=;
	b=kg/jhCIkKmxPsQs+fX22e5KrfGjxdwi+OR72lxgQz00UJpc02XgrgAeW5Yh2XJCarOmQ
	 sKiSBRuTjgL7FniZo8wxzStdOJOGmmr2j6gK8xXD+hozqeIi75xgTuaCVpGPotavXRLfA
	 yR1Obbxr5FS497eSdDU1ilsm64qT0gmwfNWZlenkGxCShaqIS+MqrjSzT3mK5Z4Tp3sSv
	 oNQr/To02y6HkICUsOc2pMtuJbqS/dIjEXlPXk2GueuxMqkta1dawUgwH0PvAoAaVX3o0
	 xXT8uZnweMBDMEqOLyD897zkxP3Wj8OJPnNnTTi/gQkvigeh+U8wUimbg+LCCXdq93Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D6Ap+KJP;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DAF606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 23:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63DAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D6Ap+KJP
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e0e8bdd43so15508751cf.0
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 15:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796513557; x=1797118357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6CI3tKjX44sadX5Tun6q4UDOB/L2gSbsRd2XcFc3phU=;
        b=D6Ap+KJPE/GnxorFStNPLDHkMeSKaplSbcmmd3kFwTVsgijMY9q1xBpQwiVy0DJ+mC
         6cxa2EaODNBJOCg5g9rkXN+AOW7RjPPSKNCRjQW3xdGFiMSTVEjoJ/gNr81MtFQD2PM8
         QIsKro77xC/Plo/W9DidlzJ5BMPzlukNCrzcIyEILLOdCK8P24Ia8m4zIg83ba6Xw+6E
         VWlmPPUnpd/2EHrg1jOdK0n21qU27YEUl4jVQQijEsebG6E5OCuOi8ATb81TD/3OILya
         gBdH++5ivUYCIkNIekazwszP2YoRzDTbCNCquwFr5K9eC5KEhSYKVsBGxFSEMRZyxzJB
         6+iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513557; x=1797118357;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6CI3tKjX44sadX5Tun6q4UDOB/L2gSbsRd2XcFc3phU=;
        b=AOuirOwRNXCN3cQSezIv5d3oyoncSk7QhCq7cXHrUYefzCgJrEZHTjoJllvOapchcn
         MBRdxH69Vgr6bcPUdhIXjhE+ECnkUqV9U8HiXRU3uVvmPuDkV4wpLlRZfJbboQiEeEvY
         xbKou0myl2bWN/x3DBx8YSOFRrGjM7xLjoEn+SS1Xtk49S92kEvPqylq3NnJgH6Sv41c
         OnjAGAccS45P61eWYhldHOj5uj3ougdm99Y7b8svvU0EIMleIqyOOkIDMP6GFPyZSZXD
         fOXptbDUrgHTijrpvGm7D1QYYxhkmEP77YYpQ5cljna9fGkFzXntS6epib49uXfz70Mg
         002g==
X-Forwarded-Encrypted: i=1; AL+hErEmVXHhLh3tkRC0M9q0NMMmPEf2UqgKsOipGVOHc6v4Po4Er5oL00mLK7gwgJw4P0izQAcRwe5dBUX9@vger.kernel.org
X-Gm-Message-State: APuU4Z8iETv4u7LJJ/ayYYIEqyQTYBPsq3mg22WXoqFkPbBpWpFkrywB
	mrmYTM8rg7W/exC4p2f7yUBCH7Mj1mBTDQWiXJxU29tWzKMJ61mNlIZ2No8OcA2cTBo=
X-Gm-Gg: AZFdTZf6L3IeDwqcntO4DVxAA7qI5EBO13BtVIJ8RN8P8op14Jn08p6vltnqJRLfwRE
	hrwMVb9CxncfigVuNF1aZmgT5mOTXKu2Y0N78VsG/tq4hnfKx5oT7U/iedOCKDLuva8mnGScf7a
	dAxwm+vsGMsIkWAmViaWR49fB7U1eb5X+CeIKeE00bZT3IEvQh8JxwO9+n870NhCxyc7UCUFo7Z
	N27zdpqIXWxaY7C0ky1GCu1gtKFSl8WgIzNfE5XCbTVEbtFBAU45ldYngjLsHWzsm3Aneve+00r
	WnvevX3t70zr2saQ69wY98AC+uH3U0PGN7qHFrSbo//gCQ25r0b4VHPbnQ4Y/FveSxCpP8Ti7l2
	JlZjNW2kh9FKJNR7mej5bDIOf4l+gshIAJxH4erLmN7bUjuSm0i8sg3K5elLp/AfMrvnawC+Z9G
	7mFCW6m9RwJawKsVLwDKrhnaWShejBx2BFQi4DLAJ438EUR3fcscIz82/NwVO3mJxbCr+P9RFaX
	z+j5tsWtLq5qyJzLHigPIJMNobERg5EV4EfyK+0QJMUZrJId0ZG9W9QVXDC7buDtv0rrDI2FjMn
	xM4WZaP8qn5/7cOLywMb6vQLBVZHjuiCWWo94YMqt9rtio/9obMyslAYK127/h83uFI3NYVv1Y8
	+hg==
X-Received: by 2002:a05:622a:486:b0:535:70b4:3f7c with SMTP id d75a77b69052e-55e38d7f841mr98955441cf.66.1796513556478;
        Sat, 05 Dec 2026 15:32:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:89b9:99c1:9dee:bcf1])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36687d84sm55779951cf.24.2026.12.05.15.32.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 15:32:35 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next v3] RDMA/siw: Fix overflow in inline SGE length check
Date: Sat,  5 Dec 2026 18:32:34 -0500
Message-ID: <20261205233234.56335-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

siw_copy_inline_sgl() adds each u32 SGE length to the int running total
'bytes' before checking the total against SIW_MAX_INLINE, so lengths that
add up to 2^32 or more can wrap the total to a small value, and memcpy()
then copies the full SGE length into the inline area of the send queue
entry. With inline SGE lengths of 16 and 0xfffffff8 from a kernel
caller, siw_post_send() returns 0 and KASAN reports:

[   45.087395] ==================================================================
[   45.087402] BUG: KASAN: vmalloc-out-of-bounds in siw_copy_inline_sgl.isra.0+0xdc/0x1e0
[   45.087432] Write of size 4294967288 at addr ffff800080069038 by task insmod/418

[   45.087439] CPU: 4 UID: 0 PID: 418 Comm: insmod Tainted: G           O        7.4.0-rc5 #1 PREEMPT(full)
[   45.087442] Tainted: [O]=OOT_MODULE
[   45.087443] Hardware name: linux,dummy-virt (DT)
[   45.087445] Call trace:
[   45.087449]  show_stack+0x18/0x24 (C)
[   45.087458]  dump_stack_lvl+0x60/0x80
[   45.087461]  print_report+0x17c/0x4d8
[   45.087464]  kasan_report+0xbc/0x124
[   45.087473]  kasan_check_range+0x100/0x1a8
[   45.087475]  __asan_memcpy+0x54/0xa0
[   45.087477]  siw_copy_inline_sgl.isra.0+0xdc/0x1e0
[   45.087480]  siw_post_send+0x8cc/0x1900
[   45.087483]  siw050_init+0x2a0/0x1000 [siw050_kclient]
[   45.087487]  do_one_initcall+0xd0/0x320
[   45.087490]  do_init_module+0x22c/0x6d0
[   45.087495]  load_module+0x3ac4/0x4dec
[   45.087496]  init_module_from_file+0x164/0x180
[   45.087498]  __arm64_sys_finit_module+0x334/0x740
[   45.087500]  invoke_syscall+0x74/0x2c0
[   45.087505]  el0_svc_common.constprop.0+0xac/0x230
[   45.087507]  do_el0_svc+0x40/0x58
[   45.087509]  el0_svc+0x38/0xa0
[   45.087522]  el0t_64_sync_handler+0xa0/0xe4
[   45.087524]  el0t_64_sync+0x198/0x19c

[   45.087527] The buggy address belongs to a 1-page vmalloc region starting at 0xffff800080069000 allocated at vcalloc_noprof+0x20/0x40
[   45.087539] The buggy address belongs to the physical page:
[   45.087541] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x1270e8
[   45.087545] flags: 0xbfffe0000000000(node=0|zone=2|lastcpupid=0x1ffff)
[   45.087549] raw: 0bfffe0000000000 0000000000000000 dead000000000122 0000000000000000
[   45.087550] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
[   45.087551] page dumped because: kasan: bad access detected

[   45.087552] Memory state around the buggy address:
[   45.087553]  ffff800080069280: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
[   45.087554]  ffff800080069300: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
[   45.087555] >ffff800080069380: 00 00 00 00 00 00 00 00 f8 f8 f8 f8 f8 f8 f8 f8
[   45.087555]                                            ^
[   45.087556]  ffff800080069400: f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8
[   45.087559]  ffff800080069480: f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8
[   45.087560] ==================================================================

Make the running total a u64 so it can't wrap; such a work request now
fails with -EINVAL instead of being posted.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: 303ae1cdfdf7 ("rdma/siw: application interface")
Suggested-by: Bernard Metzler <bernard.metzler@linux.dev>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: Cast the return value to int, as Bernard Metzler suggested. No
functional change; the test results below are from v2.
v2: Make 'bytes' a u64 instead of checking before the addition, as
Bernard Metzler suggested.
https://lore.kernel.org/r/20261205150402.97273-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261202165018.50109-1-bugs@stellman-greene.com

Tested on mainline 19cc08c1a6a6 (7.4.0-rc5) in arm64 QEMU with KASAN
and CONFIG_RDMA_SIW=y, using an out-of-tree module that posts an inline
IB_WR_SEND: SGE lengths 16 and 0xfffffff8 got -EINVAL with bad_wr set
and no KASAN report, and a 16 + 8 byte inline send returned 0.

A reproducer is available on request.

 drivers/infiniband/sw/siw/siw_verbs.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_verbs.c b/drivers/infiniband/sw/siw/siw_verbs.c
index 80ef4cb95f..95896b6f5e 100644
--- a/drivers/infiniband/sw/siw/siw_verbs.c
+++ b/drivers/infiniband/sw/siw/siw_verbs.c
@@ -657,7 +657,8 @@ static int siw_copy_inline_sgl(const struct ib_send_wr *core_wr,
 {
 	struct ib_sge *core_sge = core_wr->sg_list;
 	void *kbuf = &sqe->sge[1];
-	int num_sge = core_wr->num_sge, bytes = 0;
+	int num_sge = core_wr->num_sge;
+	u64 bytes = 0;
 
 	sqe->sge[0].laddr = (uintptr_t)kbuf;
 	sqe->sge[0].lkey = 0;
@@ -668,20 +669,18 @@ static int siw_copy_inline_sgl(const struct ib_send_wr *core_wr,
 			continue;
 		}
 		bytes += core_sge->length;
-		if (bytes > SIW_MAX_INLINE) {
-			bytes = -EINVAL;
-			break;
-		}
+		if (bytes > SIW_MAX_INLINE)
+			return -EINVAL;
 		memcpy(kbuf, ib_virt_dma_to_ptr(core_sge->addr),
 		       core_sge->length);
 
 		kbuf += core_sge->length;
 		core_sge++;
 	}
-	sqe->sge[0].length = max(bytes, 0);
+	sqe->sge[0].length = bytes;
 	sqe->num_sge = bytes > 0 ? 1 : 0;
 
-	return bytes;
+	return (int)bytes;
 }
 
 /* Complete SQ WR's without processing */
-- 
2.43.0

