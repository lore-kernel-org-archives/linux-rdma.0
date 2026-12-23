Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994575;
	b=lAbEnmrY7xIAjlS06DRX9XCR7617Xve9lTRpXB6m8NmTQP62hB531ISYgWgX8l+eAjCe
	 3tOa3ejdoP3SM4xzHS9ZsBtAnU+53j07PLiqhozH6L3snAABntWMC+tUi+zNXFAq8AFpB
	 UlVPjG0OCAWoNpDyuE7zMnGtF3lK+AOezPq4pjkmwcT4uambrIOkOPy8hs+ZLBuiDjY49
	 CPjZmpaHgwkBAF2+gkFSI67OtE9u4OUq+YzXJTjEcxkPjEyYkz5cZGLbv7fGj/9ayTsmh
	 NWQqd6SxfD55x37xh4T6gIm1QWTPLhhKo3P/8M1kcN6yas+VIKpBLVh3OO56j2Wm8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994575;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=L/Aeuq4HSGswNLyHvVmYl5173610DmLL/Z4aUeSoO/E=;
	b=qog7r17fmNSGVWckxF4wdvGAA05sJxnXKnlbpyR4m6UeOJdwCC3sKWbycG/HtXn78Y40
	 7ldB2AzUN2uhx4ClDSjyse6/nw11sjlDLun5WeJyjg9Fqf/X6J5WpT4tgJOMVm8gCaHEW
	 JfuqLZ9/OTsAFFL6k7D1CB+6/ZgoaN8MPeKKAneMm4FjZ5ZvYh4uUD9UNBxeU+Vakid46
	 GzAkbLpRFsoh7syBna5rZE92+F8TLEAxL2vFOn0GQeDTLSAyBVGYCycMD8u0ItV6DzZ5l
	 WWclEjZfEvzD/Yzyc7HLQ2+1p5R30GaGuKyH0x8X/F2rKLzZI+/GqETM//ynDwngl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WPJLO5I7;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 183C1606A31A;
	Wed, 23 Dec 2026 02:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 183C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WPJLO5I7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=L/Aeuq4HSGswNLyHvVmYl
	5173610DmLL/Z4aUeSoO/E=; b=WPJLO5I7aYCx31VjInTXSFFa7uGb3aOse8fvJ
	wFvgUL1tYaL8xxTyPoNHBN/p73HCJXCUCHGrLU9FJ8j+DfvEL2a4rHGMzMtYS3sv
	6zekrB6VXNhAHsQqNqn2j9ae6TH1hrHNQFR+CM6dlrSedoN8CU7Gc5iDTPStx9CG
	tL5864=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgA3KCBFOCtrftTBAA--.2437S2;
	Wed, 23 Dec 2026 10:56:05 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.95])
	by mtasvr (Coremail) with SMTP id _____wB3f18yOCtrTcIfAQ--.3910S4;
	Wed, 23 Dec 2026 10:56:04 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/mlx5: SF, drain fw_reset before teardown
Date: Wed, 23 Dec 2026 10:55:41 +0800
Message-ID: <179799454116.30141.7782608108272283824@whu.edu.cn>
In-Reply-To: <179792458659.3287.16719203490603475238@kernel.org>
References: <179792445089.243262.111644908968744070@whu.edu.cn>
 <179792458659.3287.16719203490603475238@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgA3KCBFOCtrftTBAA--.2437S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOs7k0a2IF6F4UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Av7VCY1x0262k0Y48FwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4xMxAqzxv262
	kKe7AKxVWUAVWUtwCF54CYxVCY1x0262kKe7AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
	vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IY
	x2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26c
	xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAF
	wI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UOqXdUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUKCGsql+UVvQAAsd

Hi,

This patch was found by code inspection on v7.4-rc4 and compile-tested
only; it has not been tested on real mlx5 hardware (no hardware
available).

Target tree: net.

Best regards,
Keqin Zhang

