Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153123;
	b=yvuOSZrg3bLSzAbS998hGUA/abP20xaXRni7nCxST2VfMtsvvMCGQjUfhXgH2ig0rLMa
	 LN80ERI1RaCGL+z4EW6z1SthhYCp5stPLnOpvlVMQFNN5kDBXgpHAONuRTWytlHZ0PLNN
	 X61JW/f7toxhSIa1UnANCyLH+J/rtnAnvjKPkVRVq+4i08wXtmGKj+jAHuSaKebRLPKUp
	 6tjX0STCbs7pGsPM7i1wICAH2LJ1zZxYQy7iC4qPUb77xlAMcBuVpZoXb/veHtQCLWPYS
	 Z8AdtBvlERkOLKEh2BZcAcqLSpYNPaCvUm+Ox1cSAT2nLqSxX4yGQH0bMIef10VvvSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153123;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=sdSn13uEghY1cqir8nVB2aH17ENL0xxA9B7uiUqfoRw=;
	b=TFAyctntLxl1qywioog15jfEChjo77trLkfVUiP8XDI4vgT3gZq2Ox91dpTzO2kGE1FG
	 c6QdzMX168f+2M8+75cxD9B4bF+5xCWF7xzwF7NPD8hq57kiu8/FCBkmYGSv6WOXBI55i
	 +IHgpVp5Dhe4vf2P0ZC7AB3+u5auzESX/dcWOEkWNY466KAGAIjJESIPcSDpawtpXadxB
	 f7XuP6enAvoLArhFgG1teuLWZzY4l5Bw/ddMwo4Y4fqJYninvKJ4+xWcLOuLIxUm2tO6Y
	 nxy+RQ1o5o+yT5t9FnWSs8ijyMQFE+qEGlReUU/jNOg33ymTPi2qRbwbcEzErpK/7Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLqOsVpN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C54A606A31A
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 19:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLqOsVpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBC461F00899;
	Tue,  1 Dec 2026 19:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153122;
	bh=sdSn13uEghY1cqir8nVB2aH17ENL0xxA9B7uiUqfoRw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oLqOsVpNDJ838B8uYO9rxXWhG0siPJ2We+7UVAyGWSEa86UNhBqUL+YK4Tjj1dQPa
	 cqZ2Vacovvsick0sLidLh31AI1JYm38rlFIllFUbPfeEGEQEQ5OyUkeHMabmrTxpa3
	 itJHoO5zTt0ltzs0/CRU8f+7LmUIRxYipc7Q+IMZ+Yy1iCceL4WyljtSXtXkLICyw/
	 l139SpFuO72VzhkAwhVvS395YsPQGg4LRCAmLoH3t4OT0XgOmp+JJgJwtYb//LC2oH
	 E0WXX7X8TwaklqB8UFk+tBZjABV2O5v41vYERzF/H+SKrEd8+AoJF6xsAfbJmz3r7T
	 0oZN+AqtnQ4hQ==
From: Leon Romanovsky <leon@kernel.org>
To: tatyana.e.nikolova@intel.com, jgg@ziepe.ca, 
 Jacob Moroni <jmoroni@google.com>
Cc: linux-rdma@vger.kernel.org, jdz@google.com
In-Reply-To: <20261130013307.2848330-1-jmoroni@google.com>
References: <20261130013307.2848330-1-jmoroni@google.com>
Subject: Re: [PATCH rdma-next 0/8] RDMA/irdma: Fix validation of user and
 iWARP input
Message-Id: <179615311892.448127.16831800139205913739.b4-ty@b4>
Date: Tue, 01 Dec 2026 21:25:18 +0200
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Mon, 30 Nov 2026 01:32:59 +0000, Jacob Moroni wrote:
> This series fixes several issues in irdma where input from user space
> or from the network is not validated properly.
> 
> Patches 1-5 are reachable from user space through uverbs:
>  - Patches 1 and 2 fix QP and SRQ ID leaks in the create error paths.
>  - Patches 3-5 add missing validation of the queue memory and queue
>    sizes provided by user space. rdma-core does not send any of the
>    requests that are now rejected.
> 
> [...]

Applied, thanks!

[1/8] RDMA/irdma: Fix QP ID leak when QP creation fails early
      https://git.kernel.org/rdma/rdma/c/6d67b41e5ebe39
[2/8] RDMA/irdma: Fix SRQ ID leak when the SRQ depth is rejected
      https://git.kernel.org/rdma/rdma/c/e440cc2bdeaa6e
[3/8] RDMA/irdma: Reject a PBL backed CQ shadow area
      https://git.kernel.org/rdma/rdma/c/75d0f2f3df750e
[4/8] RDMA/irdma: Validate legacy user QP sizes
      https://git.kernel.org/rdma/rdma/c/07a3e06c38053b
[5/8] RDMA/irdma: Check user queue buffers against the queue size
      https://git.kernel.org/rdma/rdma/c/c38b39dbd782f1
[6/8] RDMA/irdma: Validate iWARP TCP header lengths
      https://git.kernel.org/rdma/rdma/c/7a90adc71dc7df
[7/8] RDMA/irdma: Validate iWARP TCP option lengths
      https://git.kernel.org/rdma/rdma/c/e6bd8cbaf265bb
[8/8] RDMA/irdma: Fix MPA v2 private data length handling
      https://git.kernel.org/rdma/rdma/c/2c01c16951df97

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

