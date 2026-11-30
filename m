Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051214;
	b=u0B2Hj91O+8jDxanXIkdAKkQRA+G9Xnaq/0NCaQ04KRoGVQe0f488Uzqry0Myyb2/rQl
	 jkjp4uzKIeS2dXB5+RpCseAsc7zWc4063h0vXjURZo03Y0EmR8kMhU3UHg4zEgOtqBGSg
	 BdwzLxouWulwTvlLxid3YWm6bJ+lNG0BnddxIQCJH4oSBYS5CatEOC4aUMiP0DgyYeUxC
	 wZyo0TToYAJpm+zk6ssG7ttJ8D1XzNk9EWyljVYwHGTQG4f+58u7SsElMJ8RP9Gv/uaWP
	 /Zp4qvOZvlGn23EghmmMdaja/pUP4i2e0u2hdAi7TflCwcDKZrBmrqYgGtME2AE/L9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=Hg6MkjXL7ku0EUn3b+DV3RPXXJqiD/uhf2nWCIZmclY=;
	b=FpHvyPPt+Mlwz2o2aiAw0N5IRdN31kidLtANydZf/Op/MoNNXk6WL7yDSKptnNJ3pwTN
	 qfz9fcqjRr9i37JdLY8b9eqLBKLMnGRdSRKgW5nw2YSeD6x7/TP+BrTk7g0zchzFKIB0D
	 gbuTF5Y6p/9ssfIF9mS7SBI+YguSJ4cGRhvN01eXBGMvNgeUAtG+DXAK//Eg4LuEw9+g9
	 nfVuwJm3JdpDY8Uh1a6kJwbPe+wD36m11PtupB4m9F19aXPGCSUU4DP9gt8Y3EJO97Vby
	 p+9Q0v9sKujBl84G6KJ/tqPKKDA8aZ2GFYniWyWZRVyWmiuepCB/Rddcm0AlP8SXx+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Eh/1vMDV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6631B606A32F;
	Mon, 30 Nov 2026 15:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eh/1vMDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8601F00925;
	Mon, 30 Nov 2026 15:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051214;
	bh=Hg6MkjXL7ku0EUn3b+DV3RPXXJqiD/uhf2nWCIZmclY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eh/1vMDVLSONQ7uHrLkjLGZ6rpiguEDxDi9dN4S3HvasJQHEYZzpMafQozelouULH
	 sYqhIYTQyTP3sb+QZUWD4+kWYUUsji0j9P0+IDy4JoQ/PFIe4t/ONfgzaVJQm8nK3w
	 D0u30lBnLZcPBO15Ax+dw9UxQ7IN+VLa7knybBn0qEIkuPyx5kfiyyOCyDA/9hgKAF
	 SUbZs7SHCCddeccyNR0Jw8FGrcYWivlXePC9v4cKrIa0l9vTQQZHh2ddDwZmNaEswx
	 oBJjSK8wm190p0uN2gzYHgchZM64TDWBmp9lCmj7Zyn24qXzsgX9RtImrdeZm3zRCW
	 5VMs4xh7hbyIA==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next 3/5] RDMA: Document SIW and RXE reporting policy
Date: Mon, 30 Nov 2026 17:06:33 +0200
Message-ID: <20261130-b4-rdma-maintainer-profile-split-v1-3-73818fc6eeb9@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com>
References: <20261130-b4-rdma-maintainer-profile-split-v1-0-73818fc6eeb9@nvidia.com>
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
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

SIW and RXE have a different maintenance scope from hardware RDMA
drivers, which affects where their bugs and fixes should be directed.

Document their role as virtual devices for development and their
exclusion from security reports and stable@ tag.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 Documentation/infiniband/maintainer-profile.rst | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/infiniband/maintainer-profile.rst b/Documentation/infiniband/maintainer-profile.rst
index 57442ea7f309..ea47be5cc51c 100644
--- a/Documentation/infiniband/maintainer-profile.rst
+++ b/Documentation/infiniband/maintainer-profile.rst
@@ -30,3 +30,19 @@ reproduced bugs that affect the userspace API (UAPI) or have another
 user-visible effect.  In both cases, the bug must be triggerable and have
 been reproduced; a suspected problem found by inspection alone is not
 enough.
+
+SIW and RXE
+-----------
+
+Soft iWARP (SIW) and Soft RoCE (RXE) provide virtual RDMA devices for
+development and testing without RDMA hardware.  The RDMA subsystem
+maintains these drivers as testing devices.
+
+Do not target SIW or RXE for reports to security@kernel.org or for
+backports through stable@vger.kernel.org.  Report bugs specific to these
+drivers, and submit their fixes, through the normal RDMA mailing list and
+review process without copying either address.
+
+This policy applies to the SIW and RXE drivers themselves.  Bugs in shared
+RDMA core code discovered using these devices must be assessed for their
+impact on other RDMA devices under the usual stable and security rules.

-- 
2.56.1

