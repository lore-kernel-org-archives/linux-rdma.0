Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214505;
	b=OfCOG+p8zRzo2BueEqdFKPsLPBeoMjWC1Nlg92pseMAeKtpxRXC7g06R2ZNKlgABcOZq
	 NvjQK7C5nb3SieKR6Gv7GreP3tLBLggoXbJ4iksN47EQsXh+ABhEtNpIcUhLaQ+UMCQNX
	 HodDtcoWf2myRdJBJhUtuFDr/QPooD56dHVPsgZZbvIzx8PBLj/Q8D7d4eZtccT/og5Mc
	 nH/fiABJ6pMVRreFj2tEzhtFgaG5Yt5pflcmeiJNsX29GZvDqiN5ujWvFF1xuy3KOPbsH
	 hNRcNpS5r3C9UGJxTz1i2IHp790T6GQuQ5hFvGISemMOCgsGFp2AncUI78GgQcmujIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=EyXGll/tI/SZLqOQcfNkiwd1e/BZD4n/eoPtBLHEGT+oXvUON7weHFdEEZkfYpSZakCC
	 DxcL++KZakz/u1ItjRwKyklymdq8mLy6/j2d5UKDQZX9nCJhwk4Vcvq2cFGEgOKGF6a69
	 GRwJHzijK3UFplz9oBiz8L5rTFuKvBQ6oqoDo6Bwp8g2Da8jhRBCitqws5ziOYvJkzpG4
	 yuhCNYLvN1/sPK56kBHxoOrZ6WaSgCbCRYTGwIsbSoHkWP6v62/iC3yAiUG0NzMmA5Fg1
	 AgOKLoaaEoSZ7k5rqiU8RuocnJvxozLDRXxlC00IwgLKjy6z65U+5fvx5Quklb8qlJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZS4+DwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9D8606A31A;
	Wed,  2 Dec 2026 12:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZS4+DwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABEB1F00893;
	Wed,  2 Dec 2026 12:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214505;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BZS4+DwTdeN1erZBLjsxijOKMntNkFPPzZCWAn4e+NfiCQ73FdNweErcDB7xl6vMx
	 YwVp87DhIjzm0W3KgAxBMNZQFOdTXGG61ph3qCEHWrim1afUoxK9T2BejnzVc/m+qt
	 EE5V+T0OR7oxhhDhFNU8hF4nwfvfNA/iuWB8kcaImIItoV9WlOMGiUSkx/nTKlPEbb
	 RtEkfOl5BptV85tm5mR6piehRHvr576pxJyaQwNK46AkJukdRfRc/sTyZ5oF21juKy
	 VqN8A+MC8C/a+a1a2kvg4bo4hgOiO8T9ZiO2tCFK/1W0cVIGa1CuAJCaD1rR7qxaQt
	 PsYkwaZGVTPdQ==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 Mark Bloch <mbloch@nvidia.com>, Nimrod Oren <noren@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>
Subject: Re: [PATCH net V3] net/mlx5: Detach auxiliary devices on attach
 failure during load
Date: Wed, 02 Dec 2026 12:28:24 +0000
Message-ID: <179621450426.3305.10506913010274853720@kernel.org>
In-Reply-To: <20261202122425.3433355-1-tariqt@nvidia.com>
References: <20261202122425.3433355-1-tariqt@nvidia.com>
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
