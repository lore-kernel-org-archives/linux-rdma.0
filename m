Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844500;
	b=yc8G6HKRapQomufQYXsOmw6Ufy5jihrJEzpwdtuz83t8VKjS/gGYvHS7A2YDPVBXZxcD
	 t6III0Ul9G19Ydn0UwmZvHigGIfFkwQPMQqp8XeA4tsjP1IqORuS89bMCN1Q1xWjexK8S
	 8UCfxeRabzKGPgFlaLvRv1PzCII+W9eiRAx80wjidCPlTvFjJExqxtybLXzz4IzJjX/mQ
	 3cz5+TbiGbMK87uhf7Pc0TX3I7dAoWeMLt5oXNeB5h99GTMZ08Ev1gyGjwFuQta5+3xqy
	 AuAF3PzYaEJH5nKpiZIe+3sbiSTZbFofE4NkF6edqINl9pQUlosfcyUMmmCRJimoCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844500;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wJnXlgjMAaTqfDLvDJWngN1vunKrQ2n29jnBvzO2rQc=;
	b=liC+9N75XRX1VW9Nrog99XcFmmdGCtXVWsPE2ogs5hGdvUDs77VX6ueLugTnGwy2VsMd
	 V/Psa5O44t++iigT0SkQctFmZmh+23RlpBSl/r/tnY0Ex/hMSkgHgRrip1MNRn8Oqzqk5
	 jcqrWXTeuSqaB+3foKvau2VLl+ZFGaT3J/K9dohD5ZZKWDgI6B7KGqZTcXlyYMRX+dRTY
	 mHfQkay1btTeTRXRqY7DKTFsSRdS67iqdsjkpE9Vxh/yHI09TKzW2a09gKvP2CxWzLH17
	 eLLxsbg2gAlD9HCgMo7zJB7HN3c/t6AfQ+57iEDZiJ9xMv5FXXLIvw1HGCeoCtVjG5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBYiNm6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B88F606A335;
	Mon, 21 Dec 2026 09:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBYiNm6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3120F1F000DB;
	Mon, 21 Dec 2026 09:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797844499;
	bh=wJnXlgjMAaTqfDLvDJWngN1vunKrQ2n29jnBvzO2rQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kBYiNm6qNTixi9UQ48kcNi9KUQg2t5OhXgNsHzh3SDQWmrOC0DXlixRr6F9JDzfa1
	 IDBHFFJU5im7ENUNcqJEtEpvjBAVcOkGohdrolPh+h786525DhauKjyK1EeGLXmR6C
	 kkkQKiDcb5vbn9/sn4R1QLLFh32Jt87L8Fkgp1JY6vph0QZoZp/NZSStvutEf5ZOq+
	 BmKPq03SEFm9oy4n6QeFYLmfHO3tcROE+9jrFylH46m2/2W7S272+duYhuI5Ss3fhG
	 10HINmqySenLFi+BCKah1sE1qnbt4tWXA/Kx9REwyerhWGr8FVHKt4BZYT/GnyqPoG
	 E4fe0agN0ZhwA==
Date: Mon, 21 Dec 2026 11:14:56 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: jgg@ziepe.ca, nikhil.agarwal@amd.com, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [for-next v1 1/1] RDMA/umem: Fix pinned_vm accounting when the
 IOVA page offset differs
Message-ID: <20261221091456.GG15982@unreal>
References: <20261216082453.1212095-1-abhijit.gangurde@amd.com>
 <20261220092814.GA21659@unreal>
 <434cb045-ebb1-fbe8-62b7-5a0260f5ac4a@amd.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <434cb045-ebb1-fbe8-62b7-5a0260f5ac4a@amd.com>

On Mon, Dec 21, 2026 at 12:35:04PM +0530, Abhijit Gangurde wrote:
> 
> On 12/20/26 14:58, Leon Romanovsky wrote:
> > On Wed, Dec 16, 2026 at 01:54:53PM +0530, Abhijit Gangurde wrote:
> > > __ib_umem_get_va() adds the number of pages it pins to mm->pinned_vm and
> > > ib_umem_release() subtracts it again. Both take the number from
> > > ib_umem_num_pages(), which is computed from umem->iova.
> > > 
> > > umem->iova starts out as the user address, but ib_umem_find_best_pgsz()
> > > replaces it with the IOVA the driver asks for, and does so before it can
> > > fail.
> > I recall that we decided to set the IOVA there.
> > 
> > > When that IOVA has a different offset into the page than the user
> > > address, the range spans a different number of pages, and the number
> > > subtracted at release is not the number that was added.
> > > 
> > > Drivers that need a user buffer to start on a page boundary ask for an
> > > IOVA of 0, for example mana_ib_create_queue() and bnxt_re_setup_sginfo().
> > > With 4K pages, a buffer of 0x1000 bytes at an address ending in 0x800
> > > pins two pages. ib_umem_find_best_pgsz() sets the IOVA to 0 and returns
> > > 0, the driver releases the umem, and one page is subtracted. Every such
> > > call leaves one page in pinned_vm until the mm is destroyed, so a process
> > > can reach RLIMIT_MEMLOCK with nothing pinned. The count can also change
> > > when the call succeeds, if the device page size is smaller than
> > > PAGE_SIZE, because only the offset into the device page has to match.
> > > 
> > > ib_umem_num_pages() is for callers that work on CPU pages, and the pages
> > > that are pinned are those of the user address range, whichever IOVA the
> > > driver picks later. Compute it from umem->address and umem->length
> > > again, as it was before ib_umem_num_dma_blocks() was split out of it.
> > > 
> > > ib_umem_dmabuf_get_with_dma_device() used ib_umem_num_pages() to reject
> > > a zero size.
> > Interesting where AI got this idea. It is not supposed to be true.
> 
> This was flagged by a local Sashiko review.

It is wrong.

> 
> > 
> > > That only worked because umem->iova is still 0 there;
> > > counted from the offset, a zero size at an unaligned offset is one page.
> > > Check the size directly.
> > Size must be valid from the beginning.
> I did not find another zero length check on that path, so I added !size at
> the start of the function. I will reword this part of the commit message.
> > 
> > > The remaining callers have an IOVA with the same page offset as the
> > > address, for which the result does not change.
> > > 
> > > Fixes: a665aca89a41 ("RDMA/umem: Split ib_umem_num_pages() into ib_umem_num_dma_blocks()")
> > Please rewrite the commit message to clearly explain what is broken. Include
> > real-world examples showing what failed before this change and how it works
> > afterward.
> 
> Sure. Will send v2.
> 
> Thanks,
> Abhijit
> 
> > 
> > Thanks
> > 
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
> > > ---
> > >   drivers/infiniband/core/umem_dmabuf.c | 5 +----
> > >   include/rdma/ib_umem.h                | 8 +++++++-
> > >   2 files changed, 8 insertions(+), 5 deletions(-)
> 
