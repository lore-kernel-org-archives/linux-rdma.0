Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356889;
	b=ZRBJKWjQv2CV/JqZh51pRpUa2xs4kYiR9wU0LVnw75mj9EvQ4yW96RsT3RqQJ0pjV0Qc
	 VToJ/5Cg4fKoYa8cSslou2AiKlIRBHzxEcUku2LMS8jpXw2OgdT140ryxMgzxGMZoYnY5
	 ObYy0SWoGMRolmuMX20Fm0/wwZH96gpp9OUN+FFD7rkJWe9y3aOzbe7Bq7UzkCZPSKA3+
	 7XAhJyeDMyUIq8s7b6Sx6JjpcG7/aHkVDgN3qxuigKeQ0E2ffsGwp6UAVc3/YHUNadN/m
	 5HqdpQJCedNH9ryduXzzU8hHtlbNwmbv0h/no2+ddW3t3vpFqOQ8nB9b/1npJd9s+uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356889;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=sjCLrayaVQoygHcDM7wWPseUmT9InFtR5IoNGTXSTefyRATfzXJf52PwzezZxqt+0pCl
	 Ge2QeNb+ajXzJ0Eg5m4es1CvEGRJ/mNBpjIEcCJeXMRxM6yGU9ss6q38O4y1hZNlpTYwy
	 Vfy1/zUbwHLx3+586gDChEiz3rZoEwLKoafQzGqiqBRizGWINAWp8yfh6ovUXvhQUIaaH
	 YLrHFCE5MhDf0SGpM74OP3nO9sab4+R3143kbAURHrf3WSDmjB+0/e7AKKQJi+Mv7tfGK
	 jxa6yIqGG9nKXjbNjz380tNNFUcAwz9VE61SMzplCdd6718nFJ/PBZIXnka+KEKZgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhZR6hC3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D614606A31F;
	Sun, 27 Dec 2026 07:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhZR6hC3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4552C1F000DA;
	Sun, 27 Dec 2026 07:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356888;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VhZR6hC30h3nKni7Dn7qbbVMKfoamGlWgUBrSLxDiKIOhd8/BvOGJsUWTj7p63e0L
	 gJIowZ9+kmHbMgvq5y3r4Tb9a34BBTkWgJY00Tisd5CnakQcYCRNiHd46+ONq3reT3
	 W0JjFiTLIgJBI0p006Sc11B8vCpJOeMOwwci9nuSV1gAEA+EY1J4y0qZUvmMNkhekX
	 cVuTw163SM9sFNJzc4ZqXtq6XVCJE3db1Ymn0OnQ6jLt5Ttt0Z7QHjjR2fzZOk2eVw
	 1R/f1u7Ue6dqeLNVHjOdFFrkugBBH7+/5dzqgb9wx0sYduPZL6dribbrTXbxIHoF+E
	 5XIJdsrKulDHA==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: 
 Re: [PATCH net] net/mlx5: Serialize final devcom component put with lookup
Date: Sun, 27 Dec 2026 07:34:47 +0000
Message-ID: <179835688785.3287.13287057136712182836@kernel.org>
In-Reply-To: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc>
References: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc>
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
