Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094076;
	b=pgjm0rI2qVBf10uHDejZylon99zD3QLl294easXd5jWUAjaKpNgDA1ylKyq2kusPSI3G
	 neBIgf9dOOWdpaGGzBPd2rx9Rpuf7KHzezO4CS7p79C9uumeaAHp2jxeRoc3u7bYMlf2B
	 splphlXnjoLjGNejfdDZI8xKkAFHmUQWsVYRNxzGGAalws5bF8i3uxkpbQOjKBwbIaHwv
	 CSjT4NQXcJqKlHp0fiB7V0A2YIzDULIE1wgLavBzFRTqs5TLsffx/wEhAVbSPRK8UVHc1
	 Xhd8JkS3KiZ+Z+2slFXQm+24fzfCFKhFZwLlR/ldKJ6bEXvotZUrA/1k/NTBxJZU+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=SNHumDR/GXb03E9SYc+zZFtODGcArAu+I/ynnjNqx148IutbDKCdbW3Iz2z8dpE3Z/GW
	 11ui9MaEXzlHpn6CS7It/2AmHO2IMToQdMV/0duAYLkiO07Dvv5l6sNOauchHKW1cChAr
	 qRPaXfRk6P4qD+sVrRqUg4tiWrbTTNYej/4+cgSuKe+LdJ8rtQcWV3fXS98g0v3W/Y9Tv
	 moiNhhFZQpwJFH8Cn1ihiGxX8niEa058pwK/AVUaXbm3d2IoQZuj0hb3XlhNwCACfga8Q
	 MPqUnHbYplVpmIbWn7JP8ft1p0cWA0BdZdQvaOo+z0lP4vQWxKPIOmX0KTfxhjBdUcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvvdGr13;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D45606A31F;
	Thu, 24 Dec 2026 06:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvvdGr13
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 139B51F000D9;
	Thu, 24 Dec 2026 06:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094075;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WvvdGr13pjHdmcwj1Glv7eXy8dtu8Ix/PL8/nj7EmfIcPe4KGyWnN428KgosbIrpI
	 bu907QMzumnnQV7+GNd6cMdW35DfKxjhbMkWmvtN+pYJwl9aGES9GgwIkDbVuwrZ8U
	 ftPrGJHLPHWDB9cK98Jga0A+tSEsbXkl7xW02+2pokLURBkuqos1YFOD0v/+Zhbkad
	 TWirSWqLTTmjONb9LihyQk3m7uiyo64UbTZZTEzoTPLs6x+PG/JqE1mlWgWCxWGuTr
	 QdhkUl7BFv9utA96STTVSYP+ZvE+YhFrYt759Sc1k9Hy+OIXVe+ddEdHaC85oMPDWB
	 fx48NfuuoUjCg==
From: netdev-bot+sinfo@kernel.org
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: "D . Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: 
 Re: [PATCH net v2] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 06:34:34 +0000
Message-ID: <179809407458.3287.9769225104892552604@kernel.org>
In-Reply-To: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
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
