Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525451;
	b=cGG5tL512l6+PEAd+pKsH+BONVYc3oQXIrj79NAYfg1fBTiqkNMMfu8Af7YY9yF2jdyd
	 Ns0ta0LGxKbt0h0GztsBg4iGbGxu2Wj3jhrjW5t8pOxbXETFI9dcCnXaSqbinnNyqq3QQ
	 Hm+fOdrG1dR3TuhN+uh1Ozv+r5s95Pm1RHIjceSyhgSV5zJ1YGqOp/NYEtEayTXKbWXxb
	 RcoyRqUNpZZxrfYTDy9HybkqAfokFrreRk8WKg0m4Ue6s0rz/gn7bhmQV619FgEoDQv9m
	 IbJXao1oteCXS25e8Xm6dLvnhXycPPxm2ajz9g91+J8+FqaIBhAFu18eLY+arjXNG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525451;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=BIuA/b1SIrMyXVF8JlxX23TUFmCczW3jQdvXyZ1xG5Y=;
	b=0s0X3PCQBhyejbmOqUKEp/6vvcmEbbnDOFoWUF6b8peqLglEwjipdD54pBkf/C55UZun
	 mqgQYh9k5bYkba1d28V9NhgiBfIkS814jAJrSFGTcTMoES12otYBKx15mKBAZdC8mOLbB
	 GxmKRznVMYA+BZhZJIg8t31Bnw5574F00aGlBpYwjQPnNNHl33rW4+uY06hXMzpxssHYR
	 JlDh5t0+kCICDrubfNdXkGv2sWYVXZfZkzw4isN3lZguPW0KerBSqqxvBQBwwJvDugns4
	 GR6vq5R0jCZUyPDPsm9Jajh6j+4ERrsYPdUfxT1tpC/tPDx60eMUeCtf0LTCH4W12Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kbnakdTf;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B719606A31F;
	Tue, 29 Dec 2026 06:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B719606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kbnakdTf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=BI
	uA/b1SIrMyXVF8JlxX23TUFmCczW3jQdvXyZ1xG5Y=; b=kbnakdTfIp/vpxgRg/
	VImcnVC2DHq2nn0MpZA5Kts2Tj1X1guhcI2hlCqb9CJHYpKZKzBDyXMaaVPEVzTg
	td1g/wrq2Ys+swjYfWQr+sa7irtbz4Sc7rahGSjN7xYwa/9aviuVtuMrsoyKj9zA
	+QcbXTR/tDeVhOn9UF4TQhYjo=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD334PbUTNr5X9ENA--.37212S2;
	Tue, 29 Dec 2026 14:23:26 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Jianbo Liu <jianbol@nvidia.com>
Cc: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net/mlx5e: Bound GENEVE TLV option length to stack buffer size
Date: Tue, 29 Dec 2026 14:23:21 +0800
Message-ID: <20261229062322.2197288-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <0e74a9cc-a563-4492-b97e-504a256adf65@nvidia.com>
References: <20261227095320.1925769-1-zihengw03@163.com> <0e74a9cc-a563-4492-b97e-504a256adf65@nvidia.com>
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
X-CM-TRANSID:PCgvCgD334PbUTNr5X9ENA--.37212S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtF4xWw4DKFy8Xr1DKrW7Arb_yoWkCrcE9r
	1rAry8G395JF43u34vkw4SgrW7G3yDua45Jr47uFn7GF1Iqr1qvrWkGayvyF1xGay3JFy3
	Cw45W3yavw47AjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjYZX7UUUUU==
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7R8zg2szUd+cqwAA3j

On Mon, 28 Dec 2026 11:11:02 +0800, Jianbo Liu wrote:
> To reach memcpy() in mlx5e_tc_tun_parse_geneve_options(),
> enc_opts.mask->data must be non-zero (otherwise the function returns
> early at the option_mask check), which requires geneve_tlv_option_0_data
> to be set.
>
> As far as I know, ft_field_support.geneve_tlv_option_0_data and
> max_geneve_tlv_option_data_len > 1 are mutually exclusive in firmware.
> Are you aware of any device that supports both?

Hi Jianbo,

Thank you for taking the time to review this. I haven't actually seen a
real device or firmware that supports both bits together. I found this
through static analysis and only tested it in QEMU with synthetic
capability values, so I did not consider that firmware keeps them
mutually exclusive in practice.

I also checked net/sched/cls_flower.c (fl_set_enc_opt()) again and saw
that key->enc_opts.len == mask->enc_opts.len is already checked per
option, so what I wrote about option_mask->length not being checked was
inaccurate.

I'm sorry for overlooking this and taking up your time. Please feel
free to drop this patch.

Best regards,
Ziheng

