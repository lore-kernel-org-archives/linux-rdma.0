Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240942;
	b=LNTM47WjnWVkAkuLe+UTj05GqX5cBHp1W8W0A0dxicvcscnn0o23CxF37wt1tYdTSnA+
	 VF7yEl3F6fyceSqlrmWYNQhGI+nmmm9GXCZUkQxgG2fRocem6sh5lF1U/VRPp/lurv7Sq
	 YUHsgrp1q/Jwj0EbOXPnsK4q7S+uyPoOvaw8/omBDeljWY/9/F7eLDROMilftRCpvezEx
	 Ao9TzBVEHUCH1+YTJ4ILl+qsXli1W0U7s7wlopuDPjwnQTcXKs7P8uHeFHO+iQ32PeyMv
	 CNS7nzoVO0CIMVBhAdXwx8ogqaQdP+bcB5c/d8H6Q5VCXbIzaHavYO1vCrwHxhwyNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=LnWhP367E7xHE59M9YGAxMnCniFlyJd/ahiqxcrNPGy506DLb8x6ycRyf1sNJhL/KpjD
	 2X4bJHMMdIk/YwIB0dBo/2MxRNJvSG+WsALulwmSM8RPXtIGiKmIn3+5dMEaySxhyGCe8
	 OJqsAmDFNLNvG6K+Ilg1HyZPhlD9ruC4QBrMb+35VyqFOGBBU+qxZ2639MFWDpxXiwHfq
	 tbdaRoM08u0ogVVRoERuRIZ31OH/APX+spjQpVzz8psWFkZdqinnWrtYPfEj4wyKLSxnx
	 pULyik30m/yg9WseqwB1kYPOfuW0q8Hg+y9Ot5qB13cU045CnCSZQ+s0Uge7F9RwW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo2MeZfM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C97606A337;
	Wed,  2 Dec 2026 19:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo2MeZfM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905161F000C1;
	Wed,  2 Dec 2026 19:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796240942;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oo2MeZfMUGGRROP8tgMOVQRTYxSeSknbsy7R2pXjb5SqSnLg9uPrrkQkqTMr+98bh
	 P/2uEgKt+SmmKXWjCrrHo+JZqYxtLE2kRBXl4/dUAw3sFBtgoqO0zWmGfRN3KkBGKl
	 GWpdO2n+rGAeocAu6f2f4ZI3/UhmnYDRAeJ6vNm8EtC57vN0AGZMjGBPX+Nlpd/sBF
	 5s4ZmU2eqYmSHOwiHEmw/XR6l7TuXJmgeto7iL6gpL573bZHJik/A8ULwLiYa7Fg6j
	 f/+cOU/Etn93oevzxsXa0Mwug3sMa3owSbl5S/rgL5J7JcrVH3dGvmrnO3fVuIG9B3
	 qLlnovIckKX0w==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Moshe Shemesh <moshe@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Shay Drory <shayd@nvidia.com>, Uri Dar <udar@nvidia.com>
Subject: Re: [PATCH net] net/mlx5: Serialize command interface flush
Date: Wed, 02 Dec 2026 19:49:01 +0000
Message-ID: <179624094113.3305.4022452308186380654@kernel.org>
In-Reply-To: <20261202194338.3593396-1-tariqt@nvidia.com>
References: <20261202194338.3593396-1-tariqt@nvidia.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
