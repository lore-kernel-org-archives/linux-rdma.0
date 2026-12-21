Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845990;
	b=FDj1ff2OQjgzT/96StJIAB7qBu3b7se0b84h8sQc1IpzFhkQtHaUITyVAbbXKJ84zhaW
	 z0dNlZwi9VV/+5eh6Ha5T01MSO7kTYg8DFFa/iOwHAkmVaMqyp5Q8ajwrFeosa3i8jBFr
	 beh2r/2v4cYbZfNDfHu5Dy4OQ2tazTTk9Km09NwNS59men1IMVuycJsMRzqbt9wTRUtkE
	 LiYzIE3nIKqQ1vZUfKs15xfUCK/KqHwW0Qq1LRTMJDiW0E8Y8A1/WsFsgSNVcTREg94Vw
	 uhJfptO472DroOix9xjG1D3t0scF/jTFE3dO8MfT1+bqxWITJoyOWc7g1G8qzVZfcKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=XOOX6QDamx/KWlZF51eMtJ3hdUJKXIFZ360oyzwIn+5OBedKRm0YBmWobwmJavHaVx+1
	 8iHzr1ZBFKxPZmt2qFVbdlWj+ZbknVSRMXREOhtGWvUR64GsqenE/6XTGJiNEM2IS53pW
	 kOGEqnLGJ1mYwU9JBhjYkcc9Q7s+O6eH9stCdEnusV471EHgO3dtAu9Z1HxvuhBc0Qhy2
	 EtA5LPCdgSw2QpzrPP0Ob5OhXLk7y6KSxPuyDmbNb9Anh9FbJksP/i08zOwSklSgt4acs
	 5wI+0fGPHXAAm1bb9A1Dlj9LF9ZZ5stP451zcTtFpTj8UF29YntTwo4rcfbDdKuAs9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgOPltKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0424C606A31A;
	Mon, 21 Dec 2026 09:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgOPltKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D93D1F000D9;
	Mon, 21 Dec 2026 09:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845989;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GgOPltKFXr9loSLsvvn4ufmp8uLfN5c8XloQ90DC8E2QQqXs2zlJp5oko/gi4fWA7
	 Ho9IONaKIIVTzswhZNKTT3/b5mXrS+7XSd7SEVONHnHXDV3tLLwfITC+6UtGeNxSo/
	 j1sb0D5SklOpv+O4c4VM6DFnK0cm/iTMdpDEyA7MCVmj8M2QDAj5Qb57XT25JdbDWi
	 Dfp6xR6S4UBqwLUULAvpkzDI8WKGocJeCXtvwIojiB2kJz47GLsE0jmT3zX7+lUUlb
	 rJzCZ67qLbcpba8FzBQmb4EAHLpuXZdLRmY+evTM+I1SEdXWyt7CXhlYCk/Er61Myj
	 cmQq5EKqdG3PA==
From: netdev-bot+sinfo@kernel.org
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Alex Lazar <alazar@nvidia.com>, Elliot Edmunds <eedmunds@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Maher Sanalla <msanalla@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>
Subject: Re: [PATCH net V2] net/mlx5e: Fix shared buffer size underflow
Date: Mon, 21 Dec 2026 09:39:48 +0000
Message-ID: <179784598818.382735.15058505984835658026@kernel.org>
In-Reply-To: <20261221093646.3176788-1-tariqt@nvidia.com>
References: <20261221093646.3176788-1-tariqt@nvidia.com>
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
