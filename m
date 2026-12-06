Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592268;
	b=1h6QMi+oIYD2N8d208uTjAtCpJjuFHpNl7CVLPh1md6FqUSLzl520W5hok0eCrsSwAo4
	 jo6CYVGRO3TZOBX46yAPO+kVlhkM9hs56/t6VReZvV+eYkINaIwnj4JdUErQVH07EQrZ1
	 Uvj7kug86eUYORvnE1/MQvEdnFvsg7FwT8AjAuLBlA/IzbHqxgjqcsBdbqkH3GV0Nwkut
	 mezrHn660vamR+S08x+awTJaPmW7DDIUSGz4L1I4GNQob7nSIsG8AuSYe/y67kM9/58Ek
	 HCEwIT46Sm91wMiTmx3qhQQbhs7kmG08jT0VjsuPV2lIF3ACwJuThkFhVR4Pm7htUiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g4bYvR9bm15+oRO6i6VyTowTV0canm3jSOTmiIvXj2U=;
	b=OpJbRzh++8Fah398ZOifMDnU7v7lmclDjFrYU1qCr4BdkoR2iFsttfNg+il54aEKjZ9e
	 2wJXBe9WiDmUBWP24rY5f2eYzo1e0wTz8slJ7FoRZALyx83djXGr9bZ2Dom6z2zDh2Qby
	 qAYZUuMV1DwUvn31KpjEpNL7gl8GX58vShzEDQUieJ7C2ftX4TOC4axTu3+Du5yzPX2iP
	 UQNTLzd4GeR1lKxz39qaxSR5TvNpc5tMz+IKPoZm6Jd1XK3E90F+PSd13aXicwDAcIc4V
	 yHArlSRpWYEAePKaljeUh5j2LRPGlSmwKHujeOd5c5+QYtAagVZvlWEH/AoXPwxgjnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZH197ZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6640606A31F;
	Sun,  6 Dec 2026 21:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZH197ZC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D661F0093B;
	Sun,  6 Dec 2026 21:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592268;
	bh=g4bYvR9bm15+oRO6i6VyTowTV0canm3jSOTmiIvXj2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HZH197ZCmDMU5IGbjH/mDDAsnAFhV+YKrV4FFwuDme0jLrOt6BlRqefdvx9aGIs/a
	 XmLMDT8rB6ClxRgPRp4T6quSrLLLT69VDNPJf1q5yU4pbyfmVxqLDjIQZZJ3o93+Io
	 SJqczxl4gacXJP9aF5cWWYHIt4QI7j6rUWmH/DIglxabMexCkQe9ZpCs/9GpWXxNmJ
	 75y27pH7O808HlupFVJIfczW6nFN4dpyAbOYcQfvahMBpU7yzojWgY4Mm0mPBoTNkZ
	 0mt3UpBRDyqiIdk2AYL3LLZAOlWxJytQxMUzsRYw7D+DzcYEm8273pFn7QjsFaEi1h
	 5I47QDy9l1o5A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Shiraz Saleem <shiraz.saleem@intel.com>,
	Mustafa Ismail <mustafa.ismail@intel.com>,
	gustavoars@kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] RDMA/irdma: avoid use-after-free in icrdma_remove
Date: Sun,  6 Dec 2026 16:24:05 -0500
Message-ID: <2026-12-06-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-irdma-612-v1-1-1be6ab2e9d8c@certik.com>
References: <20261205-irdma-612-v1-1-1be6ab2e9d8c@certik.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [ adapted to 6.12.y: save the VSI number and keep filter removal order ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
