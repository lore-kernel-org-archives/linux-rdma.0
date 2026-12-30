Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626403;
	b=k+1jVL49yUkj2LofWOhtY00qrQWoOaWSahWOlvB+n2qIKhoPjoUAyTO/yB/AOFC7B/yX
	 IqxJa7u/9C2QeJzDk2pbm2yp4P3kqzNFR7F9J5CHN4ZU+Uosy9+tBpY5+v1FBzKw/zhQx
	 f+IYzedtq0+nctf67phifGDsCG3x2VCaEed9F6EUf5orjNjHrxPHvWejpIs+T+kDsaEdg
	 hsJjQcukCXE2dDffGqoU4qz6xIwAKdIVXogyoSQJx1zmopzr0WSGQJIHrQYNOteRuKLQ6
	 mGBArLeIsqCplGNj2C/Bkp67gnYc50FE35NKmBvMaGZQ5AtJ+D4HGcT6lYBuBmnCrkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626403;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 Date:X-OQ-MSGID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4MJOW/9JlR6UlA0T+ywDqbTNqOkOYz2PoiNenU6ZZQo=;
	b=jAX4oHjIufFH8+6+1wSE26DHcyWPR2GfkfBYP8BFRBjwiCUL+5UY2dHvgciki0NJ0bZF
	 J184TDuozGh7FHZN7Mytsap1RL/3Iu7cpiQGi+qziqUrHu9HORrdk9Hig1xE30ycGQrs3
	 G3yg7mMA4RQ9OaDL2XoIG1dKMmMG0JyrgR4D5FVTiw29volovtAWJqhLTvXIO2MtPj5yJ
	 hR0qQ0YZQy3/MOH/zkRh8r+b3HHjbW0Y4dnBQh9sbu+sL493rVrGEqzO221iemqaD9nxM
	 VQTmuqcplzhjnyxBTrlibgs9ZA7AwUZr8IHnerq5pln0yKtvlgJwcOQeH9mesY5b4AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=tFL04GsF;
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E1E606A697
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 10:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E1E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=tFL04GsF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798626394; bh=4MJOW/9JlR6UlA0T+ywDqbTNqOkOYz2PoiNenU6ZZQo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=tFL04GsFmVkjU7EmWhrL5+95kT5u08zE5eR6//sTc3uaCsYuB2HmosZmbf9gIhDtX
	 E8sQz4hQnEXCNno/Bm5LmYNTI+Ocjq3Twrs7H+FfqLc1pvdsLrXnQ8ocWe55VI2B+v
	 /TxH8fFPmWwKbENAbkA3gV4zProPz500LCEF5hVw=
Received: from martis.localdomain ([110.178.14.218])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 69E2B64E; Wed, 30 Dec 2026 18:26:30 +0800
X-QQ-mid: xmsmtpt1798626390t7cjoy3bc
Message-ID: <tencent_A7431A73E54FC1D6A254373E29F97E71C605@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJn2OB0Pl07TuE1EGOX/sFJ2D6IcZAFU4ICaJA1fJ90KdxO0v4nv
	 sejYtTC7gQWKZAKVhGs82WtAPEC4aoEJPlCXMrYr+i7QWcbEJU8ZgMFYPAdiT+oIshpXM8pD9Zot
	 XAbhgh6dWFYDK2fTgb39dFzKdKvUMvRDZulJNxJxgaAs+NgM6KldItt497sQxyBiYnaTCJlfWK0o
	 noQeRctPNU4HVFKlJlUutkOMtTYBSpEPPUzQe4bqG1AKbZb6BGl8O9Avh4UdoIZJ2E9BO90u8um/
	 lKA1SpYwZj7DXSq2pnAo1qrRwT2QgfMFa3Afi2Kck1Kppw0G43kV2YsS/fePpVrrdg33sF67VSnw
	 hkT+9JzuxAhcvIlqGLD6pSW7b8ZYkRcmRWQDmijNGfLNnlQLooMcutsr7AGPnO2XWOy4HPnBYLpd
	 Qf35fk2XAdjVZDZnl/V+fvIf7OAUB8PGwhIKxY5lKE3aH48U6GBql+SaPPDCPyggoLrE7evpSKN8
	 1CdVy6dFA5ulRiqwIKrID5BmzxwYdd6BPJx1BqY9345rDU0SiH18+VoYLvH2PO2Gst+YhyaNJLD2
	 W9fFTYBhgziCMlxVNYdy1lEilYqtR8adiKIoZFVr7mqA+LdE4WWlOSMLA1/hGBb+ZXx8Hec1IZ90
	 N+f+HHJNXh6RIG/2k/zbxSd8JVRagHsse+bragkXLRpduZK/zPbYle8fq6NkbOtSwBWkQD4dR5PY
	 z/v86zLhUKlMGcIOCaB9XsLn8lklTo//a3xfqschQBtj/hjThxUdnvImSau4YkApqdfcJQgZ1xp3
	 lTcZpZR2zJuhFYe5japjdaybb3a2dZ2R8Z+tI585ucJJd/Tp7/8icMCHBgx0p5FVEFMXsnFH1YTd
	 JnfvbTvBvXRAMyMB/oBw8fAZkWa/B8v8w01dqb4LsTM+ZKbLsMS7FqUOvHemAVlToAlMes4bfByd
	 MVvAjCsyJRTS5v3zB3HOw723oQi+a4ZyYaiTCsgTMCpZ84Q92HdUc2fsfkXWkMAYfxeXkPzGtyAG
	 6tfKv3q5SeMmh/jUIoMu4UUNBPNmr5X6TQtG79yQUKhFQDsSKdUFidJaqWXDgJ9xt4qYhHL00edb
	 uFcUgy
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Haoxiang Lin <1328216639@qq.com>
To: Zhu Yanjun <yanjun.zhu@linux.dev>
Cc: linux-rdma@vger.kernel.org, Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Shirong Qu <qc_n3ep@outlook.com>
Subject: Re: [PATCH rdma-rc v3] RDMA/rxe: check ndev->addr_len before dev_mc_add/del
In-Reply-To: <03355352-fdc0-4f4f-98ac-b29527f7dedf@linux.dev>
References: <tencent_13872C527ABC63B2FD0DD9DE949EC7C7240A@qq.com> <0fbb86c1-d4fc-4cee-beae-0b6072b79831@linux.dev> <tencent_38F3EF6FC516A5B43B7E31196971C4A31305@qq.com> <03355352-fdc0-4f4f-98ac-b29527f7dedf@linux.dev>
Date: Wed, 30 Dec 2026 05:26:29 -0500
X-OQ-MSGID: <179862638991.11036.4772739666202291225@qq.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Yanjun,

On Tue, Dec 29, 2026 at 11:40:19PM -0800, Zhu Yanjun wrote:
> We should not use dev->addr_len as the criterion for determining whether
> a device supports RXE.

Agreed. The check in v3 would also make multicast attach fail on TUN
devices, where addr_len is 0.

For v4 I plan to drop the addr_len check and the NETDEV_PRE_TYPE_CHANGE
change, and only fix the buffer in rxe_mcast_add()/rxe_mcast_del():

-	unsigned char ll_addr[ETH_ALEN];
+	unsigned char ll_addr[MAX_ADDR_LEN] = {};

This fixes the out-of-bounds stack read without restricting which
devices can be used with RXE.

Does this approach look good to you? If so, I will send v4.

Best regards,
Haoxiang Lin

