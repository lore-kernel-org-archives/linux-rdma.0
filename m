Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267459;
	b=fzJITtKaRFt+Mbs1uixYf9ImERbxaF7XU58hc7KVRq26i3OGsEbMBRJRLU3vvDJf/2Um
	 NxoD6rSnQWoYwG3McVQ8QYkUkBTQXZM8zf1mgjQqn9OmYI72KzOfQzY20pJD+SkdoxYUV
	 Lq4BXNiBfwrY2T9Of+CasIQko7Wq8+o0oMp7hviNTuv6xBScwXOAYTm9k5uNeJYHuK/kV
	 OtvjaYXKwA3ue05UPey2k4pLqIF9rZIkAaGt2Shu3Wr47eC4cGNb+I8jl9JEA61Ldwig7
	 BVFxgJ955wiV2ygbpF9z2Geo6/PjfKFg8Y2VAsage6Ib/3gB/xf1la3PrsMj5tdMBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=6xGSe8pQLtlf26a5B7wrRuQL5YyhppVuXyNG/lsFYhE=;
	b=tA7WEj1x9qB6gyvF+Kee11MUU975AeZggSJcs9VX7PQeXW357H+s6ATJNbOmWWB6gooq
	 YkrQRsexBPHrgpmrfMACHox17aI3W94ke3WTDpTxAjlEwxckVmW94+S2N/Mng3GVXr5zX
	 S6CWuoAjCoHvtByEsOPstYUwcBK7kLlXmMfh0JZMeIEWpmjyb+q0svXuwpaUJAka6zLMp
	 BK0QO5W1UC7Dt5jyBxwS+CwwsK9SgMEcoPymx4njWsWKxkgpxijwTG90A0a7giL5TU2+9
	 VDFfnilQr1soImAHDEDWtTaH+mHxuN4xZDT7w23XQvfweuLNNppH+5bIDuTckwsGztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NZbLMUDd;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03C2606A33C
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 16:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03C2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=NZbLMUDd
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9tvb227724
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 08:57:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=6xGSe8pQLtlf26a5B7wrRuQL5YyhppVuXyNG/
	lsFYhE=; b=NZbLMUDddLhUenTyAV9a+6iaFJhLOYYTCxj5HnRnSPSn0/8GVLM4Q
	N/GgbPU8lxGP8MD7yEzbi0+mQRgQra+aCOdjG3WFOo3hYuqsQ0zHL/P6qKWQifUM
	TiKD/O9keRPNbO9W1cccJDp0cOsdQQ0WdGWSQcBT7K0/IJgDS6sBFZjeVhxOnv2L
	Y6LZPRZwOsqWWKYbM8ySUYUR9SbAFpr17hFx3kf2fDlPALzMtNvixqLHN2e5heKL
	fbqDRzSJkAiyl+I88N1qyptJYIn+RCxJRIjrmhwAC+md0GoUclo38ThNUDy4x06w
	RSlDlz5Fjbk7HBUrnQnjiVyzv2L5SA05w==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh362j90x-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 08:57:38 -0800 (PST)
Received: from twshared26121.54.prn1.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 16:57:36 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 433E830AA4AF6;
	Mon, 14 Dec 2026 08:33:51 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Andrew Stellman
	<bugs@stellman-greene.com>
CC: Keith Busch <kbusch@kernel.org>, <linux-nvme@lists.infradead.org>,
        <linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20261212032435.8982-1-bugs@stellman-greene.com>
References: <20261212032435.8982-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] nvmet-rdma: reject inline data on admin queues
Message-ID: <179726603127.2108814.2219013430460443772.b4-ty@meta.com>
Date: Mon, 14 Dec 2026 08:33:51 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: F9KRawGWmOVGnr0cR6pmXMc-grOb1tCA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX7l42gOJQ2CGI
 xpeji7GNxr/NdrYGRHK/YU0TVhcex3D4MpCDmle7ZoDICDUYDqwBHIYIi6o93h0hRvmi5A6LPct
 O/syGcUoAUVV3hN5JNgBRt2FjEOM1j4=
X-Authority-Analysis: v=2.4 cv=M9zYuCws c=1 sm=1 tr=0 ts=6b202002 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=8AdAlcKCrR0SRqr1kKgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: F9KRawGWmOVGnr0cR6pmXMc-grOb1tCA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXxtfvMv+0QOIh
 X39QQdnUF7wvWugkkUe8cmhP41gdsM5dDE4cVj7GrBD8LRmee3a5sUPTv6KWmxUq8PByhy8Xli2
 lmS0aLTYzs2BV7bkezC+BJbRgDrjkVShLqY1cEEf1gpIo1LK5Du/M9XvJrPDOR2H7rJAEZ/TU5a
 ba+XTw7gsSy/SDfUyGniWSn1kUW+dTSnF0Vml8KG/vAQ1dB0HrM3x+WV2PNtuUTxhx+2b/2tnBx
 p+q/2oz6h6vHqEUnGZL+K6I4R+Ub/H1LgVTmekRakQLceWTPw7GpvWW9gVHaxwoC5i0mDdaKx95
 c8FUA4Qn5qg7m4Ja3fbQaPQ1Cfj0oxDzyNs9/XekfCzP+neKCLh0gnIWOFMytLUNG15MveCqWDC
 8m3C8KdQ/RtB0zr/bsmNaqrCLFG5K3LAhRLQypfj8VJVEERZVAHSAdL+QL36LnfYTsNAPD/m2FV
 NfhwDBNdJetDoX1wuNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

On Fri, 11 Dec 2026 22:24:35 -0500, Andrew Stellman wrote:
> Admin queues don't have inline pages, but nvmet_rdma_map_sgl_inline()
> doesn't check whether the command is on an admin queue before mapping
> inline data. In testing, this caused a kernel Oops in
> nvmet_copy_from_sgl():
> 
> [   37.875755] Unable to handle kernel paging request at virtual address ffff700200000000
> [   37.875758] KASAN: probably wild-memory-access in range [0xffff801000000000-0xffff801000000007]
> [   37.875760] Mem abort info:
> [   37.875760]   ESR = 0x0000000096000005
> [   37.875761]   EC = 0x25: DABT (current EL), IL = 32 bits
> [   37.875763]   SET = 0, FnV = 0
> [   37.875763]   EA = 0, S1PTW = 0
> [   37.875764]   FSC = 0x05: level 1 translation fault
> [   37.875765] Data abort info:
> [   37.875766]   ISV = 0, ISS = 0x00000005, ISS2 = 0x00000000
> [   37.875766]   CM = 0, WnR = 0, TnD = 0, TagAccess = 0
> [   37.875767]   GCS = 0, Overlay = 0, DirtyBit = 0
> [   37.875768] swapper pgtable: 4k pages, 48-bit VAs, pgdp=0000000044d58000
> [   37.875770] [ffff700200000000] pgd=0000000000000000, p4d=10000001000b6403, pud=0000000000000000
> [   37.875774] Internal error: Oops: 0000000096000005 [#1]  SMP
> [   37.884829] Modules linked in:
> [   37.885258] CPU: 4 UID: 0 PID: 119 Comm: kworker/4:1H Not tainted 7.4.0-rc6 #1 PREEMPT(full)
> [   37.886350] Hardware name: linux,dummy-virt (DT)
> [   37.886723] Workqueue: ib-comp-wq ib_cq_poll_work
> [   37.887293] pstate: 21400005 (nzCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
> [   37.888171] pc : kasan_check_range+0x98/0x1a8
> [   37.888711] lr : __asan_memcpy+0x3c/0xa0
> [   37.889124] sp : ffff800080eb7710
> [   37.889537] x29: ffff800080eb7710 x28: dfff800000000000 x27: ffff0000ecc2b230
> [   37.890260] x26: 1ffff000101d6ee8 x25: 0000000000000001 x24: ffff0000ed244800
> [   37.890897] x23: 0000000000000400 x22: ffff0000ed244800 x21: ffff801000000000
> [   37.891690] x20: ffffde780dbc7320 x19: 0000000000000400 x18: 1fffe0001c096d48
> [   37.892199] x17: ffffde780e8cb6a8 x16: ffffde780e8c926c x15: ffffde780e8b53c8
> [   37.892702] x14: ffffde780d432dbc x13: 0000000000000000 x12: ffff700200000080
> [   37.893130] x11: 1ffff0020000007f x10: ffff70020000007f x9 : dfff800000000000
> [   37.893560] x8 : ffff8010000003ff x7 : 0000000000000080 x6 : ffff700200000000
> [   37.893990] x5 : ffff801000000000 x4 : ffff700200000000 x3 : ffffde780dbc7320
> [   37.894426] x2 : 0000000000000000 x1 : 0000000000000400 x0 : ffff700200000080
> [   37.894883] Call trace:
> [   37.895045]  kasan_check_range+0x98/0x1a8 (P)
> [   37.895315]  sg_copy_buffer+0xf0/0x1b8
> [   37.895548]  sg_pcopy_to_buffer+0x14/0x20
> [   37.895791]  nvmet_copy_from_sgl+0x70/0x104
> [   37.896052]  nvmet_execute_admin_connect+0x204/0x544
> [   37.896350]  nvmet_rdma_execute_command+0x1e0/0x334
> [   37.896647]  nvmet_rdma_handle_command+0x378/0x9e0
> [   37.896937]  nvmet_rdma_recv_done+0x288/0x794
> [   37.897201]  __ib_process_cq+0xc8/0x1a0
> [   37.897434]  ib_cq_poll_work+0x48/0x148
> [   37.897667]  process_one_work+0x5f0/0xcb8
> [   37.897912]  worker_thread+0x3ac/0xaa0
> [   37.898147]  kthread+0x36c/0x41c
> [   37.898345]  ret_from_fork+0x10/0x20
> [   37.898566] Code: 14000004 91002084 eb04001f 540006e0 (f9400086)
> [   37.898930] ---[ end trace 0000000000000000 ]---
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet-rdma: reject inline data on admin queues
      commit: 103bc807651218dfc831b096c7fca3b34d358ace
--
Keith Busch <kbusch@kernel.org>


