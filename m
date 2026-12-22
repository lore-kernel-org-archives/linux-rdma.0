Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924588;
	b=wLtm5SQZSEFenCioBXtQsPjIh65olPBQ0lQoOz8jCcQ0h3k3IE/ZpIXoA6ED0xdzFL4u
	 HXN+5mgZ7p01ZrKgktnQEZYwUpg20rMu7CMT71II00jNsWuT86pG76S4YjmdGyOEO3du/
	 BchQQ6qXEEeD3JrrjYIPz5vgdCwgcLu/sTGLBnYgvw/683zn+dOwLeQ4e8VKLobj284hb
	 eOk0O9E+o08hSUKtFrfwfzc7AvSYdNsS/d++Y48sKzhhAs+A3CwxFxMSIV4zQtYDHhbNT
	 +yTjqmm7gqazF7Pa/9y8GAwb8u3WJ7VXb0pXLJtMe71hn+Xv0Tg8kNyXNYaJwRE2g2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=vo4UTmzz+FAGhwRzPUotVht5UYpJjA8LqmrmNTLfn12TUp1N4DSBYmfB2rNi0/cw476s
	 e/mK0X7xDIt7dbti7BF/GQ16AIQMmdnb46H6gnU0Xfp5Ot3lTujq9lVkD2aLz32ySqUuM
	 8+ikeqXjCD3a8pS4LM6RtTxB3p0T+mhIhAAKmMp3kHo4Wt/eOPcUNlsmVl8qA3aOCnpLi
	 YI2H2vdMJHdFRvafZXdK4e9u+MEPN2XwVhU//PLcf5CcDNL3usQ7v2GmaffrMlmWkcy5Y
	 qzFic+/vOuf5Jp9CNxxZcz+BCcgjG3X/0IOniabTDghf2Rpd+zx0LBs1lAzR34X/RVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSp90G4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D398606A31A;
	Tue, 22 Dec 2026 07:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSp90G4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D02A1F000D9;
	Tue, 22 Dec 2026 07:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797924587;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FSp90G4I0DJGZbxI+XW9VLcj//Vzaq76o3Fq7h9mDw0w8gOcQZ2KyM7NpILLblucO
	 Uhq8RYVVL4D0Si71pScRy7WYM6WRUtuI4RPkfJ7rRPEae9fHoe94AdKDdJWlhOTg7S
	 lPahAXQelSV6tPAz/89cRIKIM+m9ncJ1ZR0bybZqn5zCPo15TFK07Mx+HS0K4ds4pK
	 mylzCZzAHMFE5L1YDqgQe0dGgRZDC6QD9Y8p5TrvqMuQVr2hXTBLYyUE83jdNCD8h5
	 cZRjn3s8dOxRlC896A0GBYCwzbw22Gx8AkiogwBVJn3nSyoQSnt3dW2OfVITjLWZKi
	 Wy4RwrD5ZlG/A==
From: netdev-bot+sinfo@kernel.org
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net/mlx5: SF, drain fw_reset before teardown
Date: Tue, 22 Dec 2026 07:29:46 +0000
Message-ID: <179792458659.3287.16719203490603475238@kernel.org>
In-Reply-To: <179792445089.243262.111644908968744070@whu.edu.cn>
References: <179792445089.243262.111644908968744070@whu.edu.cn>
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
