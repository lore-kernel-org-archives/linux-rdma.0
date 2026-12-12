Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045878;
	b=NuGA1gi63mo/ApZIkUvP5d2nsJy/l3fj/K1qvKMiX6vwUPrHgqFkC4Lfpj/iLUBw4ccE
	 eM2TndG1bj0PiBW+VbwyUC0SvKTpj7S7j4lsLBdPAEnAGUnW+JjkwODQyWXzULCb8hVbT
	 NOyANKyXX4I+7ZJmHEy6ZSLPDo657AT/e1YoVPIMSqYjH5pxTMGdqBPUBOuAc3SuMFSZ8
	 zMPhOQqT8+wuF8wVkKeYu8himQb6udFY7RnRn0Mil06IfnPJbisKEDKahSBZxOPV7L95w
	 XrWdgh5Nxu9NsZy7HtQKHsfM6JC2y3CIHYfc8QXV68ROOkzhodGrYahf2OIYlWbvq4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LlXmGihwcgW9Dgq7L/ZOWDJ0bYA4Yk0d4S84gciAQCw=;
	b=rHJfPL9SlmeeGrDaWcfdk0PY+ozbXptj7niIH7bZgP0c7J5CB+wM7dIVtxZixQNdnEjB
	 An6z/FYZANVvWEh15N3EMdifbUueVTkNt/H2b5Imt2ojlyy8iRXCMIyHI57zinMK1qStF
	 qs59+g97n4Rgf1CNpnmcw1sPT/n8DYWPBgVW+IBPIMGVfsPfnyNuMArWOzHwagJON/qbK
	 AgZeAVbsmnic/YqI52PYG8bX979jxPfV1qwsy5lWFiHDVXI1/iCBMhXzCHajM0S6tQMs9
	 bXJaiHj82PBMocrdP+SNgSx6pJl3Ab86d0s/EVjTFaYor5FxHKOtDWRtuC+UHT/pWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Z/40tp4P";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3787606A330
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 03:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3787606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z/40tp4P
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f2f2edb19so121299685a.0
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 19:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797045877; x=1797650677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlXmGihwcgW9Dgq7L/ZOWDJ0bYA4Yk0d4S84gciAQCw=;
        b=Z/40tp4PYsh56UVT980bKnrLq+QW8naS2I1YCMHORfEVKmbKG5rpHn4ybyD6MQyfKn
         3tQkSAfyBKF6RpwKdxCsxPJMqwPUQwuWMWJWQ9NZU23TaJgE5m4vfsBsSTUL90TyDg8F
         5z/cTGsSjv3+vvcZTwNByepxkt8ccuEsVND5iXDhmxqxMrz4pOwJmV6KBmJyJ9C8++EI
         DX/yh0De48j9fpwgiCCbCYO67zV/dKT+Hu3SDy2JvGgmhhFQ/Vkbv+S8v+Mzgq0hRt0p
         zv9PXgEDVd0EYnBenu0cuOSF/nZCFYUQtkPLFABSQn+SPEsoHMeZqPzRV0AHCoq2i6pm
         LipA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045877; x=1797650677;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlXmGihwcgW9Dgq7L/ZOWDJ0bYA4Yk0d4S84gciAQCw=;
        b=m73ESDGz9Xr6lURD9vlY5j5+WueQei5csgskY7x2ai3pW++4TsueFBJMqlkoEM0Nul
         HoUHojqbX1jUBR5BNfQKBRyVgGtHFNQq/MqeAc4EGlHSN36ZGPG4dt1PNrsfmmikRZPt
         ppM7pHZidoffr8uwhp6rcaZVnQ5Isn5zBvsf+ZurBxGr+hfKL32eL2EDLThMAIGUrZEb
         wiUwzUNdY5hCfwcV/zcwVE/zcetRboActYoEkoqghB1xJ1L4yn/Gkm7MdzUyWvxXDDUc
         uXwxbbJBjl+48ase1KckR9h9anxjPo7Fx9lHAhNbhHeowh4tVkdQ/16nP1N5J/az7b/k
         HB/w==
X-Forwarded-Encrypted: i=1; AL+hErFfHl+kSazkfDEpfDoYwASRsMdKSd57nhGX0y7lbPrDfrLiD5DnYf3jlN1wwO0XbftWKj78XrkgP0OQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/TzR1A439DzU2A4ORbdW/MpzxG6KFfhobPdL5Hqygp2nlm8SR9
	oK/tsEeVbABBHgzuGo/9DxKjjWtMKj9QMAk9PkNJputQhPlYxZojjzdUTxbyiCMRD/g=
X-Gm-Gg: AZFdTZcYQhtQ/f69Sqkb9ZSdtFjMYL3ZxVXV+YGKkJaPIyZGXJgAN5yN+5N98q3MBqV
	rI4EBPNBtymCq6De8EZN+ljSTycIqB9ju1XPYT3jBuJQw8t1Oa9e1rZ7uffdKmBfOs+JNrs6JRx
	oAYI5/jwgmJpuJuTRUzm37jjcSFC/u0dOnQa441KuRpwyH2pZtVliOWJ6FZAiG81UbPYQTO4znx
	h8GHnKo0vH9+LVT6Oouy609HoqPvowg11f5VanCn3VA9esxr0XF93TG82KsfA7iDwVxIAZuHfBN
	y3CwmGzHUKT/ymMnRH4L6d7pFEIefsW132GhrOcRXLcha2IqkgqdUhK9F/g7lHkMyNr3ndngkSZ
	4Ig1rS33VslbTUgmomhVeD6Qr6w+l+W56O8JYjxx6uWWQBJVsG6OFJEiEPJfBcwiIhGlGmJhSdv
	DEFzxsDA3615dyk2zR0FA/FtjOyeKcu4xBG7uZOGqFaLjKlyb/tbmuit7dy9+CaLdnlYyPUPZHM
	IioylbBgzyUTsjJtoubmRo39zJ7EL1tgHGr14puNkvZB7x+OK8coKdv0xmfcZaYA7cv/di2Jwcq
	ZYeMYf1q4d/YRLi8/XWFAEnNzNs2AvwludXXdG8fvnUyTlyi1RkGaeCSrA725kBNq3nvLKFo4LV
	V9Q==
X-Received: by 2002:a05:620a:7004:b0:94a:d8ed:ad7f with SMTP id af79cd13be357-94afdf3cd4dmr38877685a.70.1797045876711;
        Fri, 11 Dec 2026 19:24:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fb8sm380722485a.11.2026.12.11.19.24.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 19:24:36 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-rdma: reject inline data on admin queues
Date: Fri, 11 Dec 2026 22:24:35 -0500
Message-ID: <20261212032435.8982-1-bugs@stellman-greene.com>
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

Admin queues don't have inline pages, but nvmet_rdma_map_sgl_inline()
doesn't check whether the command is on an admin queue before mapping
inline data. In testing, this caused a kernel Oops in
nvmet_copy_from_sgl():

[   37.875755] Unable to handle kernel paging request at virtual address ffff700200000000
[   37.875758] KASAN: probably wild-memory-access in range [0xffff801000000000-0xffff801000000007]
[   37.875760] Mem abort info:
[   37.875760]   ESR = 0x0000000096000005
[   37.875761]   EC = 0x25: DABT (current EL), IL = 32 bits
[   37.875763]   SET = 0, FnV = 0
[   37.875763]   EA = 0, S1PTW = 0
[   37.875764]   FSC = 0x05: level 1 translation fault
[   37.875765] Data abort info:
[   37.875766]   ISV = 0, ISS = 0x00000005, ISS2 = 0x00000000
[   37.875766]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
[   37.875767]   GCS = 0, Overlay = 0, DirtyBit = 0
[   37.875768] swapper pgtable: 4k pages, 48-bit VAs, pgdp=0000000044d58000
[   37.875770] [ffff700200000000] pgd=0000000000000000, p4d=10000001000b6403, pud=0000000000000000
[   37.875774] Internal error: Oops: 0000000096000005 [#1]  SMP
[   37.884829] Modules linked in:
[   37.885258] CPU: 4 UID: 0 PID: 119 Comm: kworker/4:1H Not tainted 7.4.0-rc6 #1 PREEMPT(full)
[   37.886350] Hardware name: linux,dummy-virt (DT)
[   37.886723] Workqueue: ib-comp-wq ib_cq_poll_work
[   37.887293] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
[   37.888171] pc : kasan_check_range+0x98/0x1a8
[   37.888711] lr : __asan_memcpy+0x3c/0xa0
[   37.889124] sp : ffff800080eb7710
[   37.889537] x29: ffff800080eb7710 x28: dfff800000000000 x27: ffff0000ecc2b230
[   37.890260] x26: 1ffff000101d6ee8 x25: 0000000000000001 x24: ffff0000ed244800
[   37.890897] x23: 0000000000000400 x22: ffff0000ed244800 x21: ffff801000000000
[   37.891690] x20: ffffde780dbc7320 x19: 0000000000000400 x18: 1fffe0001c096d48
[   37.892199] x17: ffffde780e8cb6a8 x16: ffffde780e8c926c x15: ffffde780e8b53c8
[   37.892702] x14: ffffde780d432dbc x13: 0000000000000000 x12: ffff700200000080
[   37.893130] x11: 1ffff0020000007f x10: ffff70020000007f x9 : dfff800000000000
[   37.893560] x8 : ffff8010000003ff x7 : 0000000000000080 x6 : ffff700200000000
[   37.893990] x5 : ffff801000000000 x4 : ffff700200000000 x3 : ffffde780dbc7320
[   37.894426] x2 : 0000000000000000 x1 : 0000000000000400 x0 : ffff700200000080
[   37.894883] Call trace:
[   37.895045]  kasan_check_range+0x98/0x1a8 (P)
[   37.895315]  sg_copy_buffer+0xf0/0x1b8
[   37.895548]  sg_pcopy_to_buffer+0x14/0x20
[   37.895791]  nvmet_copy_from_sgl+0x70/0x104
[   37.896052]  nvmet_execute_admin_connect+0x204/0x544
[   37.896350]  nvmet_rdma_execute_command+0x1e0/0x334
[   37.896647]  nvmet_rdma_handle_command+0x378/0x9e0
[   37.896937]  nvmet_rdma_recv_done+0x288/0x794
[   37.897201]  __ib_process_cq+0xc8/0x1a0
[   37.897434]  ib_cq_poll_work+0x48/0x148
[   37.897667]  process_one_work+0x5f0/0xcb8
[   37.897912]  worker_thread+0x3ac/0xaa0
[   37.898147]  kthread+0x36c/0x41c
[   37.898345]  ret_from_fork+0x10/0x20
[   37.898566] Code: 14000004 91002084 eb04001f 540006e0 (f9400086)
[   37.898930] ---[ end trace 0000000000000000 ]---

Reject inline data on admin queues by returning SGL Invalid Offset.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 03b7d7c0643b in arm64 QEMU with KASAN, sending the
Connect from a modified host: Oops before, SGL Invalid Offset after.

A reproducer is available on request.

 drivers/nvme/target/rdma.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index f386c388da18..42d0dda0e589 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -877,6 +877,8 @@ static u16 nvmet_rdma_map_sgl_inline(struct nvmet_rdma_rsp *rsp)
 	/* no data command? */
 	if (!len)
 		return 0;
+	if (!rsp->queue->host_qid)
+		return NVME_SC_SGL_INVALID_OFFSET | NVME_STATUS_DNR;
 
 	nvmet_rdma_use_inline_sg(rsp, len, off);
 	rsp->flags |= NVMET_RDMA_REQ_INLINE_DATA;
-- 
2.53.0

