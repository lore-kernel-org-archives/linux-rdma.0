Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985506;
	b=uk747qNqssaOjk2EGzZoLNguxvzDTX+0IvyASw1au6/sTkx5VPxbzRyt/k+1cW6suCRG
	 8GICJany2Q1YXPZsqIOeHzLASc0Y2mWqQ59ekr655GhB2a8vo8hyHOKSxAnWRGYFesTES
	 DKtuh7duw2JAkzwm5POIvniadunUMJVYSvsr4WdzqoWi/mM5RCAD21eajVkRxHhHkfC8k
	 +X0xKQf5WBc76S4rVbszN+PvnUHNkT+sWd3kgKSFQHz1cVV19BL7T+Wny44w2hj/+wwOP
	 Erjvqd9oNbnYBV3yaR2+iO1c+JFCFaZcmq1tpfOW7xgKCK4z7Ot7VhU4Ak1xW5NogKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985506;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ikxXF+Qjo1JgpkX0/jsY2z3PY+mEorDkH1C22ztOY+Q=;
	b=IONtYYF9LhMnfTbjg+NanDN4boiG8H4io7hS4y1//s4uA91DoaXL+IRxhKlS6eaAQ0la
	 FOVVsD8cTVe719sPthz+T7xpDILitisSPO7GWRA4NuraXJYBqi3BWcGnsw4QWXwIaVPb1
	 37Mr+3Z9GloiUtgMcyOdSgBr9QZSut2PzcEgv0kf3NlBTA6KleRBTlSMH/1TIQvg63K88
	 cqszibZDh/B3Gb0MDiS1Q9wFdMjNuXEWracDt1Q2NqZ/cSrYmXr6gQHJi/gLGdKKUAOzd
	 DgQmIFHHK2JfkaDduS5DBP215fMngqYZBdoZAlnEG4NfmdeihtAIiEWHdiMr7b6u5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8CMvuU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C50606A31A;
	Wed, 23 Dec 2026 00:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8CMvuU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64E0E1F000DA;
	Wed, 23 Dec 2026 00:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985506;
	bh=ikxXF+Qjo1JgpkX0/jsY2z3PY+mEorDkH1C22ztOY+Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=A8CMvuU7c2hRoqkNv3oIsek6l8dX/3EPclWgehd3piq/zWsopktC5MC0ssgU1WfV5
	 Tuc7k6Tai1j2yYUuUWhZJN6EsLwKH1VL3szOHT0tQRND/fXLzQejWpn2w+22kbFklv
	 bHa8LpvMAP+i17yW333A1/Z+qznVfOlub3NPC+BHMoYhdCM17fqA7YVeEy3mVAxUT6
	 aXQHVniYDOcLJLJYcrIPEuF9Y01JsemPT9PgesNl8LK0fshp7fdsawVCYWqbZVpvIj
	 DsZWJY7pTjUD/KWh9Rgv+YT2/Y/oosFeos73WKHyKnsDV0VAFo3ZtMs/xI8K0SjmAQ
	 pgh2NfK+WpzAA==
Date: Tue, 22 Dec 2026 16:25:04 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu
 <cratiu@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman
 <gal@nvidia.com>, "Jiri Pirko" <jiri@nvidia.com>, Jiri Pirko
 <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>, Leon Romanovsky
 <leon@kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, Randy Dunlap
 <rdunlap@infradead.org>, Saeed Mahameed <saeedm@nvidia.com>, Shuah Khan
 <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net V2 0/3] devlink: Shared devlink locking fixes
Message-ID: <20261222162504.14528c6f@kernel.org>
In-Reply-To: <20261218061616.2263829-1-tariqt@nvidia.com>
References: <20261218061616.2263829-1-tariqt@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 08:16:13 +0200 Tariq Toukan wrote:
> This patches fix a design flaw in the cross device rate scheduling ([1])
> which resulted in a deadlock on mlx5.
> The first patch fixes the code, the 2nd patch the devlink shd docs.
> The 3rd patch (mlx5) fixes an additional race due to inconsistent lock
> usage caused by incorrect shd propagation.

no longer applies, please rebase & repost
-- 
pw-bot: cr
