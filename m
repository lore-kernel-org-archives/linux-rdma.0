Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216908;
	b=uoP1lhbp5tcasRkRGth1uc+Ng1OT7QWU84817+ULaF8ro+2aMauD1Mg4ZyGD8dxJwH6+
	 +apDI+0dfH3PO8wvCK4cNgiDn0SIUNgZ8aKwMO+qryPGk+wMV0NGO/6Ffzjt5WYw1t1K0
	 NycR/8AwiuCO9yyOXgnKzJGL6f+XKphHpCwdVAl6JZT45m9ZiaSECJnreLowN+Xgh5qM6
	 EPui8jAy6DUu/mzHdSo4gxW15DdnqKbwP4ZOqCNkX+deOeyEJDTk5gwjWtVzTXKz/BwJv
	 4V6i8lwBQQim0cqNoi/JIbZZfTTWyo6ioCx+138cuf8FlgAzDXD/zCm/pkk4QT7wdtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=S88yGvd9CWRJsna8M85R2r8RWklJzb4N1yLcxYRPnJkO4wUMlO8/8Ea/H/5Pg3pf22rp
	 SwA60Ix/hhY6NCF98y8Y3MyabhkH0V5XW4p5ke+NbQbuHhDs7M8Cj7FnicKe53lRZX1Kt
	 OzsDi+PO4pGU+aFKF1sti7eDPFQrWop/W+pU4o9DqhAnLIszGDar+57nGPwW1p/rBm8XT
	 sihdO5U80MmyJg1f6lD4POVMPHhG3ats1/BBsImsXhkuvaooGEzKeClQIo6a12+fOrDeA
	 6B137456dXL5ZlU9o6r+EbedF1WY96h4WpD/ZWio4Fnk8jwE1hjs/Ujq47AzZXiVYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baVMBDyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6308D606A31A;
	Wed,  2 Dec 2026 13:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=baVMBDyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FDDF1F000C1;
	Wed,  2 Dec 2026 13:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216908;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=baVMBDyTZFleodonDvq58VnUtK49Tmu1xQ0Oe82fFdKFGD++ZoybjtI+Xs3KzkA8t
	 9IyfKpqE8nx1MsA/2HP4FDJsR21+drXRqtnb2NWaxsjS2DZcBth0QuTT5VZFOgYL8S
	 YRJYtBsvF6R+OK8iz8wOoUT8k3nxF3K/wJzDYm1iw20dSAyTmWVFG/KRKATeZCJg43
	 cTjJu4FmtU30wYHEqYg5eWwN7yRUNrRk3FJ3aU9J0HMsul94Ytglo57ECUR2YnCYUd
	 bLyz4WgRqvaRcCmCpBT5I7EKwRxsMC7+OgIOI9M0a6bH9NyF56YZJPrNc/0DSW2tvz
	 eBESpM2lzsSsg==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Jiri Pirko <jiri@resnulli.us>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Parav Pandit <parav@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Shahar Shitrit <shshitrit@nvidia.com>, Shay Drory <shayd@nvidia.com>,
 Yishai Hadas <yishaih@nvidia.com>
Subject: Re: [PATCH net] net/mlx5: Fix divide by zero when a function has no
 completion EQs
Date: Wed, 02 Dec 2026 13:08:26 +0000
Message-ID: <179621690676.3305.1852714431801806486@kernel.org>
In-Reply-To: <20261202130435.3442321-1-tariqt@nvidia.com>
References: <20261202130435.3442321-1-tariqt@nvidia.com>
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
