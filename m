Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008748;
	b=UDwB6b2bGEZgGc6lGs588PdL7moiwLam2v9alfc/SdasrG+9/IVrQLYOlla5Y+sADfgx
	 6srpNxvHCzaOyQEnS4/mcNpR13ev74qZlZ/YziPqoM+tDM9td5y6ToJc72yyUmOyttkJ2
	 Di4OVA6FzgtjbyR/zWUJJajynnJf1YUek9R2Fp7g+wPG/TWzQF1hzmYGfa1DYwH7tqvdt
	 0ySpd0AM1Gpp2lAg9g3lSDrapHBJdz4R6I/xt1g6qrd83csK3r5zJYXXBndpu7a2yMs8u
	 qiqFwRc4jCYyhH0kUWernJUd3JDg82kBPJT2dsnX5Rfc/FaSiaa227iDwEKOfdRnfCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=a2G8tuMSYG5cgFtOrhr9cviHfFQtk1QuBtOl3RUgybPpDqjtgAcPsBHsiEPB/EtMG27G
	 MQboEkZKv0mz3uNb/0iqiJeJqXSY9+r7blUS8bja+YnU2lNZXaKmZV12DUr1Zc8WZ4b4D
	 hyJG+1w8NG5gWlUHx0NfGHYOymxuE+FUYdmVOv58fKP7yTAtzjIbPlsGf2TEmE9IZsF3B
	 6f/k3d45JX4pnf0ulTaRw9lJYt9IrPHKo+XzLbenR3YOp+s1eMvt7lRIXFYPmI7WA3qIX
	 fX8gUg77tKX5yDgGsjwtXcyD9ZthScyyo4dqKuI5hVzTU2sKSZXar4h6UsbKwrBRlhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZGMXfjw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF712606A327;
	Mon, 30 Nov 2026 03:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZGMXfjw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B34611F0089B;
	Mon, 30 Nov 2026 03:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008748;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NZGMXfjwQl3A/DQHnWwIC+bKEWvFJXCIZtHuQXuwF17KtclbHLTP7NcO7Q3ey/Lcl
	 OpQw68eDzfqPK0eL+nbaD/HI8AHS0Hx2lAaS0FMSMgzwYC7YwdjbGrWTfzJX7NZ2jN
	 mkTxx55MSwYrF9X44OnSgYGKv7zl6pGfibHhGV1ag5acA5i5rTsnLckNOlmiOsTJaH
	 M4/NlgW5vgySxw2mdSWAG8cuNpqfkYmrwb6nyNl5DAs8wc4fTY4LClg6ZU/wD8d0+v
	 fYqk6o/lsKYOSZD8Oqf6APNxSzshN6cngkDE5MDjSm7b7pIBc+Et4HycfmjJ0aXgEb
	 mKZrqJtyXDDKw==
From: netdev-bot+sinfo@kernel.org
To: mdshahid03@gmail.com
Cc: tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, matanb@mellanox.com,
 ogerlitz@mellanox.com, jackm@dev.mellanox.co.il, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx4: fix missing error code in SR-IOV validation
Date: Mon, 30 Nov 2026 03:19:07 +0000
Message-ID: <179600874726.3305.3585755876896554927@kernel.org>
In-Reply-To: <20261130031453.15554-1-mdshahid03@gmail.com>
References: <20261130031453.15554-1-mdshahid03@gmail.com>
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
