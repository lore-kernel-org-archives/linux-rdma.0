Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904457;
	b=GY2SdsTL2OLKtCDQvwsPIpFWqJqi59rcotOov5AbVILOdA5XyqJbD+WFXDonO+aPfmsF
	 9W3/Y+Np1JjpA/KX4QaTcLNeK4bvtheGvAKL8VI3kYN+re/7CXnW2Lw7hYyCNIIi5qUgB
	 pIonsNRKRdkF7h6+aMz85HluYBTRC0q4cwnJzhqJB/wz9O4bifYzcHBW+F9CeDVuhuiYz
	 0Dz+ALM9iIfFP5ozWPOOZXzOwrkOmqgW0qxpyPCe5Nd11aXY0E74NLs07OlYwiiqJEZDp
	 AEUPLlMIukTxJKji9Y/0g6Un3Wf5ASGNiDjGb+5+TWXGASQgyI1nC1fsEfDckNuW7uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904457;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=KYZ3VBhOocnOD2A4Ad1aPcGBokjaFNx1DCpISiypg3g=;
	b=H1LbhW0l26JK8x7Tik3dcLkvBWsbL3HC0n8as/GmOdGWhio9nPFuNDbzFVy6FrCHsjHe
	 gNNTP2HtJHBhbKtmzXursWrW0BUnG6W54s9QQ3hwqJ3CXdefexCFg+r4zAJGmrE0YP5Lj
	 AToNow+kk62Yrm+cJ6AAGOFTHIiTVIVuJH6cy3PdScSPivDCL9+H0C+V9st/6pUP/wzvA
	 gsODBhTnC7pSqTRpBxGdLE/sA7d00NuLflkajV2aH18u5AxAbfC2kkCv12tbmVY4TmDmP
	 odgNQcSg5G2sG70V+VZOCbdLCb2fAit1cVlXfxrcfByvhmFWr8KcBJuZ3jZUn4zau/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCZusgVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB26606A336;
	Tue, 22 Dec 2026 01:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCZusgVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7948A1F000D9;
	Tue, 22 Dec 2026 01:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904457;
	bh=KYZ3VBhOocnOD2A4Ad1aPcGBokjaFNx1DCpISiypg3g=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=cCZusgVlH9Ezwrlc3/cRazAgADHce48GVCIN+KUgXyXX94siPsBFBBzqkwPwBvrZh
	 r3nNH0OFU7zcyPVsdnee8+1xTY/Ffh51aZnpCgd0yaT6wzhumMuxUldVGQH+IC6ZSp
	 hyZwbIebjj9tNU1IR16BPpy8gtuEwaLi9qHI6AuKaY6fJtBr5JLWkUpzdNY6bPBkLH
	 g3n6CJmke9oUmjz0+HTe9fInWQkP6mka3VTnhc36PqqepwwLCBv0KVqAzZso01b4iW
	 FuTviFqHa8RY427kJra5P61MwZ0AL9mYN42PjXI7uyshb+k9+XM93690ZQDodZ4L7f
	 f7sGPca7GybFQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FA243808236;
	Tue, 22 Dec 2026 01:54:17 +0000 (UTC)
Subject: Re: [GIT PULL] Please pull FWCTL subsystem changes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221232728.GA400981@nvidia.com>
References: <20261221232728.GA400981@nvidia.com>
X-PR-Tracked-List-Id: <linux-rdma.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221232728.GA400981@nvidia.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/fwctl/fwctl.git tags/for-linus-fwctl
X-PR-Tracked-Commit-Id: 3ed98027846bf3fdb2053c626d70cde8e33ae9dd
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 11bf2970ed29572859bd159ba8b4d17afe71fe3a
Message-Id: <179790445613.532978.13749712491262826084.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:54:16 +0000
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-rdma@vger.kernel.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org, Dave Jiang <dave.jiang@intel.com>, Saeed Mahameed <saeedm@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 19:27:28 -0400:

> git://git.kernel.org/pub/scm/linux/kernel/git/fwctl/fwctl.git tags/for-linus-fwctl

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/11bf2970ed29572859bd159ba8b4d17afe71fe3a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
