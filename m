Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051203;
	b=DkF0RpZxI9EkL03qaj1xUr5mxAijM3S+1zrgiEDT6/v35bAjzJiMHV0hrhSGZ95PfrgJ
	 bJ/cmQtQnUzYHKAHDLZEuokiDZrlnJ42b9Ju0OocHSPDz5OUOG0Bu1d8t37Ca32U7/OFS
	 mtCWO4I/xITsqsdqUAoZMh3YPftm3Ri0iNnkPy0V3bijVXlQBRjnM5xDjlLD39qH0GxoG
	 PgoZnEWf4rGn9CjT77OIADgpNqZZms4u5FJIntlAmOh/UB6T9zPRbZyYItNrJHo1M+HKM
	 YFf4ubTnJaDCfkDqhDBZQ4rF2DHmTSc7pjXlxwWGbsBhsfUrM+0WB8p/aWT2hgeM1YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:
	 Content-Transfer-Encoding;
	bh=6cWBTQZ0IV9TGzzssjlympqWN6Me7kbinau4tazxJM0=;
	b=ypxefFanfka2lXb4uIDlF2HQA3C5zdl3xfbYrF7fwwmiF+hzcwsSBxT8DaSI6mMejyKS
	 3sVjqAFlAKoT8Qiiw6pjUiE6kpbHl6Vm6+sH2RvICrL8uhjog/4EFFsSHyOyWcTx1RwWO
	 e2s0doRROoK7LjoNdAD3JXgFbwQ48bAeFOoAdARUNU4j9BMam3477xSwirxaRlw85sxDD
	 2iNFdOciz9g0KR09KbPA3XMuc+XSPRTrs/A6StB9ttA9cf6V+1T6rOwRsReXwSKu+Ms/9
	 ch5ByGqYQVEHiwprJr9EDOhZOBQyPyoOcVkd6qarhK11BbxNQyFLjOdowGmQSjWvhFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9bqr8UU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB80606A31C;
	Mon, 30 Nov 2026 15:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9bqr8UU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B425E1F00896;
	Mon, 30 Nov 2026 15:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051203;
	bh=6cWBTQZ0IV9TGzzssjlympqWN6Me7kbinau4tazxJM0=;
	h=From:To:Cc:Subject:Date;
	b=e9bqr8UU9pHS0LD9lwXqvH2hyMCxdyiXy6a2ta9cEeyK3qCO0W+PyKziwPKXlLrZi
	 SAMy39M8A6jXW50onKccJFhZkcBgTGcUxc4MJiwnNbAf26KTYU1B4D2a/taI0faEXi
	 GyUDoIuaTBnZppp+vuh7YN0SsYOj2IWuWc0BbtNEQCtTSUmegpedyFmE/5ecfUkvJh
	 Kt7d2GUXcW36Jzgbt6aI+CRNsiijm6areCQt9UfTYr5ah8shF3x4/Gr/YiJXnzns1u
	 rtqyEzvmXYga0OFx5zMGJiWGVB2WKh9ZOeQ3uwmHo64QJFL5ORUlpGVJiDaR3lCOYi
	 lr1rtTXb8LEog==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next 0/5] RDMA: Document maintainer workflow and bug-fix policies
Date: Mon, 30 Nov 2026 17:06:30 +0200
Message-ID: <20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261130-b4-rdma-maintainer-profile-split-63d83e817e39
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

RDMA contributors need a single reference for the branch workflow and
subsystem policies on stable fixes and software RDMA devices.

Add a maintainer profile describing the development branches, stable
fix requirements, and SIW and RXE reporting policy. Document the -rc4
cutoff for current-release fixes and require Fixes tags on every bug fix.
Require full kernel panic output in commit messages that claim a panic.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
Leon Romanovsky (5):
      RDMA: Add a maintainer profile and document branch workflow
      RDMA: Document requirements for stable fixes
      RDMA: Document SIW and RXE reporting policy
      RDMA: Document release-cycle rules for bug fixes
      RDMA: Require full panic output in bug-fix commit messages

 Documentation/infiniband/index.rst              |  1 +
 Documentation/infiniband/maintainer-profile.rst | 65 +++++++++++++++++++++++++
 MAINTAINERS                                     |  1 +
 3 files changed, 67 insertions(+)
---
base-commit: a8671ee9bde18105775c2307bc71b0933bd24ed4
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git for-next
change-id: 20261130-b4-rdma-maintainer-profile-split-63d83e817e39

Best regards,
--  
Leon Romanovsky <leonro@nvidia.com>

