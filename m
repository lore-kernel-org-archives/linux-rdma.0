Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904459;
	b=Wnyo+uEfwZRaP1oMroSheSzVBlgasFGVR0RQHMzbJ2og3Ff2OPcNVUEzMEsPKJroTsXM
	 4Qe06/kbcy8LOuWiHOb86e8SV4Z27uyAZ0u4yKKJDzfhlNCzwPJxLil+mJ3kwyiMz+dP2
	 YVRXBf/X0dnlWsDfErnOy+8PzzqFHmUfVdklAmhHzLMsuhQ/qiCwJWx42lRqVorKD9OHT
	 hDA8pPFBrFI7j7uTTerCV6I4aLM87ja1NO4iMXKwa2XqCbsec7kJul9HP82Uy5iSuExHN
	 oC44nBDviDgvNQRaTedO2bMVA+uB6Bq4zjWUymU0MewgcdY51xiK/7CfhyE659s4czQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904459;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=k4zDsuL/fLf1AqW+dKOFZhGVQ+oueYIV0gUL8xAHJng=;
	b=xS0Aqw9SkWGw7+C/XhAMnJUrRXVgVW3UWg05rSYTOEAqErZvC3C37t6555fVBbRuMrZI
	 SHfaBlklmM50F6W9sMsAGIJAH8N7TRXmA5K+xgpvfZaoaSPdLmoCbznMuS4/lQoLA0byS
	 45l41JsPbNQkjWNESiI1vjzqOwBB8HIeQKy6EGi7wPswpyn2+lzmuN9/DN6eH+JDKLwus
	 dODzxEQ97J9fTcgi2w1LyP8cTwirIYq/ouowph5s1kpvUwGYj1SzSLspSxFz9WTSLTPfc
	 aVcbxJOpo6Se4SaEdBz9ASAzRTqvBOBwkL89zSBXarvwbg909Uq9oXAXkBtfORwBx+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMezSqnj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B62606A6A2;
	Tue, 22 Dec 2026 01:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMezSqnj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B63911F000DE;
	Tue, 22 Dec 2026 01:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904459;
	bh=k4zDsuL/fLf1AqW+dKOFZhGVQ+oueYIV0gUL8xAHJng=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=JMezSqnjnE3KHaJ7lcEhv0uLqxxhy/b89wh73QxCgoheSaTio/dP9kvruV0eivMbT
	 eqMwPda1l37IicO1Tqk/0ZpacXvrgzarEtNOdtKKTqn3xikdrgqJSK2A7QipFa+mzS
	 37scizdGPqBkzUZaAsw6hf77RgP1xIv+AZXeYKJ43Hnx98cCff5gnzUUL+6G6HIbv9
	 OCO+VPJL2yd5fxl+cfoTLSulXpBnb0hYyDx2MOpeZbSXpQDgtcQsn+oiiFfhFSW9vZ
	 BFh5kQYVxVBtt6w50t52616cK7sUnz4fP6CyymS0rBF5Iv05amUr4N+UTTZ/bsnGm8
	 /BSQ2Vw12VBQg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB4A3808236;
	Tue, 22 Dec 2026 01:54:19 +0000 (UTC)
Subject: Re: [GIT PULL] Please pull RDMA subsystem changes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221235713.GA404921@nvidia.com>
References: <20261221235713.GA404921@nvidia.com>
X-PR-Tracked-List-Id: <linux-rdma.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221235713.GA404921@nvidia.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git tags/for-linus
X-PR-Tracked-Commit-Id: 3e89eb91d933d52e6d160df46d26516103537b7d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c912c0c963de8cfd561de2f7711a06eb3a623f6c
Message-Id: <179790445849.532978.8490939555604156724.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:54:18 +0000
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, Leon Romanovsky <leonro@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 19:57:13 -0400:

> git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git tags/for-linus

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c912c0c963de8cfd561de2f7711a06eb3a623f6c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
