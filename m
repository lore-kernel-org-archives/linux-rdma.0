Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775777;
	b=glMKTJo30JkpS0Rtue9K3GRO5r6bGulj2YWMGDJuGt2ySfYDfwpLE/IMPdljQy/zekeH
	 7xeUlPPJs/n/GRx0gUVnZIR4fv2+HxryCAKtlV5Nnt8hzSNd/tsNHZlzXLUD9wzzE8MQX
	 cEVJ5UiyHtG7w/x4sHNb20Pkd30Jf5rWPFMqTOMr9WQLe/9prUjsOtelCnG+zUlWYvOeY
	 16+vDo/0+HpAuVG16mzZtbmfT4hsj1THKr5L7tbGZXEESbMBhd3CNLLdLDOI+AZkcnzkv
	 BrAgBhyoAIikvKzEGPpacdxGpwHEFXSzrhymc+kPtIXUO51vxgsMDQ5Vk5LhQWl3l3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Originating-IP:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=NK7lj5LZBV7pQw+xmnL1bdSdrHW1sh3G4kz17QCuwsM=;
	b=KBdfA/G6VIAvjAAHz7JeuVSOLMnE2pv4f3HbaZoeqqCw5fAUt0C/Sw0LmBEl7SGGJymL
	 1kpQ05iqkBR/f5axMBTjg+nIAkBrylo5nKnH+qyI/9p6qgpevQ6QNmwE752xWRh6S8/jj
	 ZwhGxgEwc+sKbm8EJSTsXYhTixBbbQ861ginJxfaoPuwXDVOlmIc+mPCdmhi5FZHISxgp
	 dYUgLqKBWwAXECsXYudf9SICS3mBvFsc8CTeWn7gMLC6v39o8i3EFaiB8+Cd8pM+bW4Ey
	 /QgQ7YM5xUhTWSyPSh5YM76kgEQtiKeJnL9tv9BtLM6DLLxQMjSgRo3A1/prZlYyIbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EHFJByhi;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E48606A31D;
	Wed,  9 Dec 2026 00:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EHFJByhi
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B901HXp1020657;
	Tue, 8 Dec 2026 16:22:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=NK7lj5LZBV7pQw+xmnL1bdSdrHW1sh3G4kz17
	QCuwsM=; b=EHFJByhiBJ2VemsMVcpSydAsAhOKoxj6xARELtclybSN9RSpPIGgA
	Rlo06RFNza6yLDT8mjhtPTQhrEGfIAcNHMBnT8T5XU5X+2BYzQ0sk5IOpjQWwAKe
	GsnYypdu8bdcIdEAz09i59DCDTukJqmby11+pRuRAJsxOfF6GR5uxdbDeEmu23Y9
	0rHBJhJmhHqst5FViPB8YiJkSqSRBHkXnxvuI/JSWxRuV3XSjjTE0XLrxIzCs6ph
	TqP62Iz2dAT79nmhhvIFwgC3X5/C1vtPwg7MjOL7bzgVWUnfB5Q4aQSw/n1YrhqY
	ZOcIWCLNOR1Mosze83tTtRzeUBhY4aX8A==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jejard2bm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 08 Dec 2026 16:22:55 -0800 (PST)
Received: from localhost (2620:10d:c0a8:fe::f072) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Wed, 9 Dec
 2026 00:22:54 +0000
Date: Tue, 8 Dec 2026 16:22:53 -0800
From: Todd Freed <toddfreed@meta.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-rdma@vger.kernel.org>, <bpf@vger.kernel.org>
Subject: Re: [PATCH net-next v4 02/13] psp: take the psp nexthdr from the
 packet on encap
Message-ID: <axifXfOPBPEhhGfW@devvm71050.cco0.facebook.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
 <20261207224731.1740952-3-toddfreed@meta.com>
 <sashiko-outbox-257633@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-257633@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMCBTYWx0ZWRfXz9DXVUiZIoLe
 IN3SeoVZ9PhHluoKuvBi9WubCM4psjL5JlGXVwp2IRX7Pb/6Hu8k3II0n7oH5P/F6IohVqGMx+X
 scVE5Hm6838/ppOoEPD1hwfX/h6qeNLyCYJY2c6XVo2CfIVw/v3SFvQe9Fmk9usinsUbV5s02pR
 1cwCI+UKWtX983ti/3xK4YcdflZaETUtJlyDgPrIYovms8TYWDqAhoEovRuzrik0o5xwCyJIhwt
 XXPvSzIx0y6rRgRVLQV1WtOAij9QpR8wwBnmitIjo4WU/sr+1PY41vjSktZU7L9qHHK0v1GwyWa
 g67Kgh5E9dXl2IZl1kg2nKwvnzMOqjxsQBUb2viiBJzUMIpmkBO4exqNrRnTtHI8/ljNjx4tv8s
 71HaIjVzMr2VeIbaNpZkQYzYEBIF+M7Nyv4nz6hnC2Ejc1AtJAocJHmW2joVWhkV6JIJAFdj2w6
 WZgIQHQAo+hY45i7wDQ==
X-Proofpoint-GUID: VCXn2miNneO5w1VZpyFKrwUiB-xJ9oZe
X-Authority-Analysis: v=2.4 cv=ErpHPicA c=1 sm=1 tr=0 ts=6b189f5f cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22 a=VwQbUJbxAAAA:8
 a=KtmIMySpl_fv5WqxY8AA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMCBTYWx0ZWRfX2gnZH/jSxY/l
 Onss7o4g3CMeMn4iHfEuxasfALR9ZPeguAXa8Pr6kMANVZ/WvfBNKf+2hOqzTNQVBrV6tsGKsPg
 dU1qgcAtRydkqnYLOU1MlgfEfnJF1IU=
X-Proofpoint-ORIG-GUID: VCXn2miNneO5w1VZpyFKrwUiB-xJ9oZe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01

On Tue, Dec 08, 2026 at 22:49, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> As reported by Björn Töpel on v3 [1], does this add unnecessary per-packet
> rcu_read_lock()/rcu_read_unlock() overhead on the TX hot path for non-PSP
> traffic?
> 
> Virtually every TCP and UDP TX packet has GSO or CHECKSUM_PARTIAL set, and
> mlx5e_psp_is_offload() ignores netdev (never checking priv->psp) and
> unconditionally enters and exits rcu_read_lock() before checking
> skb->decrypted.  On CONFIG_PREEMPT_RCU kernels these are out-of-line calls
> with barriers, doubling the per-packet RCU read-lock overhead on TX even on
> NICs without PSP enabled.
> 
> Guarding the check on priv->psp or testing !skb->decrypted before taking
> rcu_read_lock() would avoid this regression for non-PSP traffic.

Ok, I missed this aspect of the analysis. Also, I am testing on systems
where CONFIG_PREEMPT_RCU is disabled, which can explain why I hadn't
measured any difference.

I'll add an skb->decrypted check before rcu_read_lock() in v5.

-Todd
