Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483045;
	b=ciU20//NE6Ly+j91crIc+4bGYJfYZ2h96+0f6l/0VxQigKFV602y14LegDx/zVEQlTQb
	 zFQh5rkYt3bzw4/u/NbWHzBnO6V5Hzmnq63V8rEHtPO9eL4Uczugh+Gabw6i3/DpVUF0K
	 Nod2qSbl4cI5PCoktP17cq5hxxxD4qo+UVBBEHWISOb0ZOSE7ltsslLk7qr/8vuuuJfVo
	 0ruvLhE7k+8CrzCvgTAtdG6+6FTlambYnNtMBNlRcBTTv5Cjp+YdBQU6DbWWc6dWDkCrr
	 j7ZcdaKUw+UU39pKWrXxl8KE72R0maIO9hrfGLQI/E6Ja6Z7konRomrRyaPjjnWxAbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qdYe2ZSezEoP/WgNEqDPGBUFOsId++TcvLGLRSX9Zeg=;
	b=drujawn44HWLlRfdjNu4Hmwmco8kzgXxdjw6DJfIl7MCYEzovbDvN/pxN2tgW5u++C5m
	 zaGqhPbvQlkTnm0YPR4UK/p7SJfzsd2RrUnxVH+1JFc2fp4u5CISMr49c/X+5odjVyH/E
	 +wXJaq753Gma7LSXTTXiQGjybkMkGsLQvtG7LErrrWqOKiczcdXevfkco7628/K0xbqlv
	 tgp2aKr/ajFEeCJYF+7cZ0Fx2QL4oetcXgxu7GpfGbb2mqmitSAJ7EeAAjzcY61MmiDJy
	 DRqDRd2bc0ncinTsLg7xatSshtfz5C8w4wbhLlmc/5ljtk9zKsbhGLfSLExunUgPBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EYZCs4ch;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE54606A32F
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 15:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE54606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EYZCs4ch
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5365f9a04c5so26936661cf.1
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 07:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796483044; x=1797087844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdYe2ZSezEoP/WgNEqDPGBUFOsId++TcvLGLRSX9Zeg=;
        b=EYZCs4chYwgj4Yjq5RkytCbToBBKdeinaOBy5rCKaMdJZ9K0UKLHccV1ye5HsS/f5V
         kc1Z10+9RH7pXUQKKFBmwnZjaBa8qdJ5G9UqCEZfbsr6ir+W3q86ua2Va4jAgjKSnLen
         wNsBtw7+4Csnfwa2bFzjef0QrEeLaUnH1wcMQmIXISdgw0BCHLozzk7deXKtZrO8BNnR
         wGYwnOJUqmiTsj3PL8sYJ3wr2AoVZnC9ij5Hq5jGCbM5zVSWnC5MTL6SM7Dc+w30VQmc
         bB3LoSc81MrzTqkRKm6Ejb/b+6Xnmmea+HfT+bQ1nVXEAiyvOE+IkZ7Y/crzdCYh4oRr
         yyPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483044; x=1797087844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdYe2ZSezEoP/WgNEqDPGBUFOsId++TcvLGLRSX9Zeg=;
        b=ZFT+cuMXMOGiMm+VsD/Xren6IVCOeTVd1kORi+b615NMakmIJVmOzJeYpKSmtxVUMf
         F3JYwKQmxFacnOHiF46+g07yXpf0My1yC6JWhwctHoDb5Aa8JHSmq10gGZY/WyrbUKs4
         SpeYud8LdiitnUHOizR8wOZwK8OB4bgT5CSnrAhsa1INKWzmw+AdzzngY6W+6t/i/PBp
         AQJc/l1Nv0o8xvrhw6bH1yOvSHLBD4bWaTGwhZubysQmuSQ4/Xy06lNAnLmRzaNhqYYc
         02fPdM/BYQxKoi3DR9UvAR2NWefwlYt37QiRE8VMGUhv3L2f+GiSiw3ibkAZ/HSzLOoT
         2ShA==
X-Forwarded-Encrypted: i=1; AL+hErG1bx7ul/Dc1/wkIAZrNzhQya9cGzbSOgxrHtO+2MMK7i7MvO/B5Ah/PXoKBllvKkGrzpne0tIM+wKt@vger.kernel.org
X-Gm-Message-State: APuU4Z95K7hhvi99x0Qq6XhOLUOtz5+mcpLq/LHLv9wtiyW9t6Mm9bgc
	OLLG1BROkuifDrfj7iWk9K9+ykiW9bHbWCL7l1i5tRXvzmmOp1iJoFkKjChVDRcT+FlARSF30C8
	qtaUQp4s=
X-Gm-Gg: AZFdTZdQ+AcXw7MOTLPG8TtLCBHYAZnE8e6M7BabFzdOhdTFAzbP3N/HtgX80DzR1fS
	A1vLu2+KXAZuicadwMtyztR1B9HTd5MzV3axViNrtiq79+EmWkcF7PrqeUNzec+pY3C2Hl0g8z7
	17gbUMaB6rSV5ZtKNqfT/R0MMzM6rhx57xqTkkgU8iA5RaQrHsLjUZmFY0r9PVO57X7AGzPYvlC
	H1MSUEK3LgzWGT/e350KpTtPYc98/Yy1476MKf1jEYq9G9GHtyzH+KCmuHxSImtctw3nBdsZu2S
	wEV7QuUwB5NqrcYHd1YB2ss5BMMprX1Wfm0B6r2DwzFg17OVUQED+U7J0Cc1QHs2s4YegzlYQxp
	4gB22YApm7mrc6pjYDcCNxEd/BtXUana4zkoqrDRWMZATXB9Yj+BrWMSYrzekSWYcjN9lSZO8Aj
	me2I9QsYpdMu3XO/Vf4R7xOAT9o08JtijpGzw3JzRH9hQNGHeZobvSH7/QHaLHoPC+fL/yNH6mj
	83RYbJE0gkvlcunauI1NemL0wA194ZwlUvgYVFelSwU/AjiQNSGerr2Ci8XTDp993QMpgS9JUYP
	Uk0Q6/hwpCKYlyq2ORm2zUxiCpNEZFeGUk9IuYbPJBJPKNP2NGvqsEp06ASbS0LBSlh50mhTRov
	fSw==
X-Received: by 2002:a05:622a:4d4c:b0:535:92a6:22db with SMTP id d75a77b69052e-55e385b09c1mr84816501cf.1.1796483044082;
        Sat, 05 Dec 2026 07:04:04 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:89b9:99c1:9dee:bcf1])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366710d8sm46184621cf.21.2026.12.05.07.04.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:04:03 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Bernard Metzler <bernard.metzler@linux.dev>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next v2] RDMA/siw: Fix overflow in inline SGE length check
Date: Sat,  5 Dec 2026 10:04:02 -0500
Message-ID: <20261205150402.97273-1-bugs@stellman-greene.com>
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
v2: Make 'bytes' a u64 instead of checking before the addition, as
Bernard Metzler suggested.
v1: https://lore.kernel.org/r/20261202165018.50109-1-bugs@stellman-greene.com

Tested on mainline 19cc08c1a6a6 (7.4.0-rc5) in arm64 QEMU with KASAN
and CONFIG_RDMA_SIW=y, using an out-of-tree module that posts an inline
IB_WR_SEND: SGE lengths 16 and 0xfffffff8 got -EINVAL with bad_wr set
and no KASAN report, and a 16 + 8 byte inline send returned 0.

A reproducer is available on request.

 drivers/infiniband/sw/siw/siw_verbs.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_verbs.c b/drivers/infiniband/sw/siw/siw_verbs.c
index 80ef4cb95f..1a650f5f91 100644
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
@@ -668,17 +669,15 @@ static int siw_copy_inline_sgl(const struct ib_send_wr *core_wr,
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
 
 	return bytes;
-- 
2.43.0

