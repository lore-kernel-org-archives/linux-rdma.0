Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501624;
	b=W3kiX0ZYIlLRA+n2ZpJdodJzTzzN/t/2jiLh8BnaKPMxti8EkNn6LAobaAQJxBMMwQb3
	 qWblvof8OYJ5t0ZiIcmDAQUyMxbZXtcH2DLMHCx4ocgaIDhNhPjDXtO1TmMtnq87WNmKL
	 sBYXseO0qgCuD8O7TQCQWMrJLtNeqTohPXR+uF/6Rm1yOhvZu64i3X7xRd6euMIxwLtYQ
	 5BIHUnUiVtzWZsF+OCBIaxpNEiTUKslZq4wg3xZZO8ofnZTfJWZo36LB7xI2vhJInvLqh
	 i3F7DOGMsAgo1WgStycL/03PYqrH4g1euueR0hUNBsKmw9XwXaO6TNoQQ1MUvau8sXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501624;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=grOrmCv/aotwfJd5Jeo9McqFThYqWCClB+kipyulLyM=;
	b=BjvSWy+aNz6jydoputf3SZDCc48JBSISPI/wbGqD49eY9msgFjw6ZcD6rCbaBrrrKHTc
	 slzT5ZL1tH9DXYskNFRnwTtADO1pkinUOegawFu1QHGrjc5d/PmgxcdcLxDXBbHnnQAcc
	 1RFun2LWPc6yUe403dFcvNCrD3k+y8N8FkAvumRyTvxc9wnNE0VNJLhFL2NBiTJdN8g8c
	 UARSp6w30DsQejnfxotNo/TW7s1cQq+plfK4CeC99VMYSDXxzePXUKHL5TYQWoWyZu44j
	 HyH9HK36h7OYEs9u6jRjiZTHmzCPdJpPFXLhFhHfb15QYd2YDZw1ijItSeTLpFQ+0jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS6llRdX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC40606A33D;
	Thu, 17 Dec 2026 10:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS6llRdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9001F0156B;
	Thu, 17 Dec 2026 10:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501624;
	bh=grOrmCv/aotwfJd5Jeo9McqFThYqWCClB+kipyulLyM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kS6llRdXdb7LMpvFvfHnWhDGsIwZBgl7cRN9yIbT4rHTib0do373KWXZB+PRO2VkX
	 ThvLeQ2Myan93MeDgosUGY6iOqKPLVayRtK/VBVK/DOKwr0LLlgDwwIxUowWsnvuwQ
	 7rCSCN+yfP5gsP/k51+fKLxQLisWJ7Ydeg7eOlTt/DmsVcuyLEIA+q6ua3s4s/XC5a
	 vaMrTUsFDDAVt6mBDourZI+jn+kn2lXoIL0fSbOdBybrevmGppz37xnlU/zN9PJ5Bm
	 hKHaJXSYE+MtPvMaK0clz6pRGeXbydr8ZKKIfasMeWN1+79vZBB6Wj19r7+DOqGoaK
	 kPnojgdTtKqzg==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Yi Lu <cod2643377464@163.com>
Cc: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>, 
 Cong Wu <cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213074643.395-1-cod2643377464@163.com>
References: <20261213074643.395-1-cod2643377464@163.com>
Subject: Re: [PATCH] RDMA/mthca: Release AV entry when host memory
 allocation fails
Message-Id: <179750162113.547094.1200510182726231875.b4-ty@b4>
Date: Thu, 17 Dec 2026 12:00:21 +0200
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


On Sun, 13 Dec 2026 15:46:43 +0800, Yi Lu wrote:
> On non-memfree HCAs with visible DDR, mthca_create_ah() allocates an
> on-HCA address vector slot (index) from dev->av_table.alloc via
> mthca_alloc() and then allocates a temporary host buffer via
> kmalloc_obj(*av, GFP_ATOMIC).
> 
> If kmalloc_obj() fails, execution jumps to on_hca_fail to fall back to
> dev->av_table.pool (MTHCA_AH_PCI_POOL) without returning index to
> dev->av_table.alloc. Because ah->type remains MTHCA_AH_PCI_POOL,
> mthca_destroy_ah() only frees from the DMA pool, permanently leaking the
> on-HCA AV table entry until the table is exhausted.
> 
> [...]

Applied, thanks!

[1/1] RDMA/mthca: Release AV entry when host memory allocation fails
      https://git.kernel.org/rdma/rdma/c/19208b68a07acd

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

