Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364169;
	b=X3xY+l8/qR74dxuJES7l63EF+Pe0m52O3ETgiZitKRg1BZCLjpx1PR9tCBLh2aN6NwmW
	 vIOqjoQUfNdbUvaoXtY5uhhWr2FBPX6SLxOrrVb8M+17GsEri8bhjAcLdWQxSHEAEEg9D
	 WxoshsfnJPL0QmTHSq4SX931R85oZF6xtAO1xhMRk35IHjoPKavLmJg3PqnlORhtBqDad
	 h7FdXbFR1YoEUCcqlsDeCVGFpOZW3Y7g3lrcAe2fnssZ1PEVHBiDqGPJujhETroibbWFf
	 uNM/mfCnIG9vS9j4aNG2s/Tt8APkChe4RxTxmJQhW4I9XuPhbr85sQPsG6E9daLmgRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=3FqJ/4n91QZcI+XoYyROXLpTrvkOEimt8qFD0h0HC+GhCN8GAhHiZbt/uzH0/M7EzrpG
	 mnAeu4NedUy990aoVSzQzEE/shO68mBjKxOA/STW5Q+3cYcsAbAE4CBrp2PbixINDonMF
	 0tqdQCudoRxRj7aa9DhpJHx4zhnp5RIXE7FANv3eISjvGKaI48ffndsMBecIqusaBu3Ct
	 U7SGnWTtWljiOabSyVfxQGiZb042KrmXGiA3Mio+C/tC60i7yi0trgil+t4r2jEfZ56G+
	 L1RzIjHPn6VzqSZ9MYoCerLuYx63kUGAO9dAWhTqM/7kmxacWJgzBeTdce5M2ldEqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcKInilX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D1E606A32F;
	Fri,  4 Dec 2026 06:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcKInilX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72CE41F000CE;
	Fri,  4 Dec 2026 06:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364168;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BcKInilX7Xt4DZ2wmcar/M8y4x7d114qFFWQZ7wNFk1Y1AaYSBMB3Zq9RZ0nJJZoF
	 R8E0wrsD1OVgAj2T98lKW+bScLZZsvZO+zD6zFQfIhSpUCUq0jnHrbumLw4/2iQ1Q/
	 u8ZPZe5uXUw7KFZ9c2NXe7ov1/0A/y1SsWOEIN5h/5aJ+cxwajRueHF2+T2qg2YsiD
	 Jv5TDr5383oyBsGdL+aj8Ykd3IiOewXwHmt6oikDl+4kbulJmy+oj/OVrIEjrRpo/P
	 oyCS+wAt0I2GGdm09P8qWGMCZ2zTutetDV7TwqUfuX4fipxneHaiiaHC8Xy9NEBqWH
	 IR9+1AAfLb7Qg==
From: netdev-bot+sinfo@kernel.org
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] net/smc: unmap the sg table when a DMA map
 coalesces entries
Date: Fri, 04 Dec 2026 06:02:46 +0000
Message-ID: <179636416694.3305.5473995478225734389@kernel.org>
In-Reply-To: <20261204055639.228261-1-mjambigi@linux.ibm.com>
References: <20261204055639.228261-1-mjambigi@linux.ibm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
