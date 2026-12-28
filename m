Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436465;
	b=UJWlgzPXbomopmHEZpPJwTlqLKTdShT859LgEzhJiFRFMHuIJxMfaRd09N6qd/IC/08M
	 euUF6O+24faPDFXPWtWinC3QOUN1bDbsOiJQ8yn8rundayCGP0VqenUjG+g88FlwY9Ln+
	 KmYrTfu0Gw+F4Y/XaR8aLZ/lhAE2BmdGqp6yT16lFO0El9DfOnC0Vd74aR2dtGIKKK4jt
	 rRuVKjlgmyFm15EViB7g2WPTAOK3vPt1xapmFB1XRjaqD1ws9Bpf+CyV3iZuRsszF1qPV
	 3y5yQ7bkva4wA0TNcyMjzyueQEhDdBGF5crKGwpUok5Ab/tpBq7+12zh+RFgUJLLNQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436465;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=V3PxxsypgnSzWwCkfYheOi6y1jLE2SWQGuerPrSfK7I=;
	b=QiF/fc5uzLFFj+zloHVudXaNd9m62APdCwZjte+SIVhm+WQcOgujgEZt0KVYkz2zt6mp
	 VNGIuk7uLDEdCtwbw8D01roBZ+MKP1hMby5/eVyIoEl5NUFF1Tmpcn/nRr3G4Wi729RuX
	 6tqhr30uaKd5oRQV1Tw9aGU+QO1rSZHG00Q7Tl4SKIvu1TJu/0aoDgXEd/J6o8PwPHwXo
	 RZU9ihct2rGhJM50v5FCDsWPx2YVrnEmdxB5po7fiRYFJe2PoIWb3YJIUbZ0Kagn902kQ
	 rMlMQlM6J1SmX/668O0dwRmgEJM7PcbpFUey5sYpDmqdL6IELpN8+EoeKe9Ojj7gQxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=iM0bE9qK;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3B4D606A31F;
	Mon, 28 Dec 2026 05:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=iM0bE9qK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=V3PxxsypgnSzWwCkfYheO
	i6y1jLE2SWQGuerPrSfK7I=; b=iM0bE9qKaR5Dng5oUdEaj3gugt2Jhe8KnuO23
	OOG1OEtyp3bhVKwijCGQrwiPeUqCXJ18u6FHaOWEO+yhIbZPRst/U/ub+nB42PP3
	zXXCWOnaVaJMj+yWVJNnMqKzshK0NYwobc09nqc/HYVzSiy//zgh7xCnmVnb9AEW
	QrxbDU=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDnlR1o9jFrCPfGAA--.52463S2;
	Mon, 28 Dec 2026 13:40:56 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.61.8])
	by mtasvr (Coremail) with SMTP id _____wAXDl1N9jFrGcUnAQ--.44637S5;
	Mon, 28 Dec 2026 13:40:55 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Moshe Shemesh <moshe@nvidia.com>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/mlx5: SF, drain fw_reset before teardown
Date: Mon, 28 Dec 2026 13:40:24 +0800
Message-ID: <179843642455.7781.17613928307681457378@whu.edu.cn>
In-Reply-To: <2ff542f9-5485-467d-8335-2aa6bd735f9c@nvidia.com>
References: <179792445089.243262.111644908968744070@whu.edu.cn>
 <2ff542f9-5485-467d-8335-2aa6bd735f9c@nvidia.com>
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
X-CM-TRANSID:Bg4BCgDnlR1o9jFrCPfGAA--.52463S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOU7k0a2IF6F4UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4c8EcI0En4kS14v26r126r1DMxAqzxv26xkF7I
	0En4kS14v26r1q6r43MxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1D
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7xRRRwZ3UUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYPCGsxL2YXJgAAsi

Hi Moshe,

Thank you for clarifying that SFs do not participate in the firmware
reset flow and do not receive these events.  Please ignore and drop this
patch; I am withdrawing it.

Best regards,
Keqin Zhang

