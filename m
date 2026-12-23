Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026255;
	b=fu5zCea9SeTROamdI/H7/w+Ao9iMzA16z50kCJdl287zecn135Z4qRAS/H6ECC1c22OP
	 YscE/UP+4FLse8h39EqWsbQwUt2uY6QOa0216z2bKrf87UYAWU0GsFvRCpCg6J1w7+BvZ
	 LmID1flJPc+uHow3HAmCV4cj+YEY+by/lGg8T0kYiLsBcrgm/0pG9bEhuKwbm0beogrdL
	 izKmwebiMQLYfbzWJxtmiv0clEJ3IzEw7kIt4r/JB2cN99O1q+EvJgaItzH54/YdF4KI0
	 InpzHJSMrVQK2nj98/HjGZzMYg/zmZTvX4rnZHcxoJAmQ5VClBlkFEanUXrzIuNIPoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026255;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CIplbHPy0B0+CrKuxAZFPLHEI79YRRtCs1r3E2xpMNI=;
	b=IHvXSTJnx8YAXklQtITPO/XQSq7D1W/DmozoiM49hn/5UjQ+sYfhfQOnb8lKam8q1f6Y
	 D3dU3LCgajOny9ceFk8eBnzZALdqkYKU0zeOAN/Yq2tdKAlNBkYszGFDD/Tuy5vh1Jlpq
	 4QASXo/4PGjNfnF+CGXawI+3PU6I+d+eO3m3ji9kUVpZfZRol24FGEKyC94SoO8xyn+QV
	 r9TBcU+t8fmINNCzldULMEiwAI4JwteTPRIhRhAhVXXGet88XxlF+4vOPxPtFm4rCY460
	 +Ip9KxyFH1KXAMqt2yBEvnUx1vrQ50Vim/h8SGiiToi3eRf8x7eGKShVb1iiU/qbJXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hW2jxGcY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0958F606A31A
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 11:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hW2jxGcY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0610E1F000D9;
	Wed, 23 Dec 2026 11:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026254;
	bh=CIplbHPy0B0+CrKuxAZFPLHEI79YRRtCs1r3E2xpMNI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hW2jxGcYwCK9og+u7bjn4CUhcaOThH4ed1YRLUsAUVrV0fVtuCiClScl+ettldDqJ
	 jSuCV00hlmnU924WGUKU7bSLEwM3vtQOVPVYX1LXjMUWbErY2iIKF82sWj4UlspscP
	 9uNaIXcvl8cvGHEMoyNo3pakwPO1jc9NIHf9gImDWj+o000fj14foI58swaqg4WZhU
	 9nGyUmarpunCsOJdcTfciWF7s1LyUqtdHtLkZjYv8mBgtQSoyEQv2/NPs/D2PUpdn0
	 3OT23cuyutvAdQyF2pKDP/MottKQEC7TA6aE3jSReOvrx+ogzIWySRJ0Fa48vWar44
	 V1wWPAU23oKIg==
Date: Wed, 23 Dec 2026 13:44:10 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Cheng Xu <chengyou@linux.alibaba.com>
Cc: jgg@ziepe.ca, davemadmaxxx@gmail.com, kaishen@linux.alibaba.com,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH for-next] RDMA/erdma: Request only the used PCI BARs
Message-ID: <20261223114410.GF119829@unreal>
References: <20261222061517.8246-1-chengyou@linux.alibaba.com>
 <20261223082733.GB119829@unreal>
 <7a8ef095-3008-4bc1-9a6c-3150d250ffcb@linux.alibaba.com>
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
In-Reply-To: <7a8ef095-3008-4bc1-9a6c-3150d250ffcb@linux.alibaba.com>

On Wed, Dec 23, 2026 at 06:09:27PM +0800, Cheng Xu wrote:
> 
> 
> On 12/23/26 4:27 PM, Leon Romanovsky wrote:
> > On Tue, Dec 22, 2026 at 02:15:17PM +0800, Cheng Xu wrote:
> >> The driver uses only BAR0 and BAR2. Request just these regions instead
> >> of every memory BAR exposed by the device.
> >>
> >> The exact BAR-mask check is unnecessary for supported devices. It can
> >> leave regions reserved when a request succeeds but the check fails.
> >> Remove the check to eliminate that error path.
> >>
> >> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> >> Reported-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> >> Link: https://lore.kernel.org/r/20261220122132.4030-1-davemadmaxxx@gmail.com
> >> Signed-off-by: Cheng Xu <chengyou@linux.alibaba.com>
> >> ---
> >> Note for reviewers:
> >> A local Sashiko review pointed out that this patch could skip a required
> >> BAR if it were an I/O BAR. The required BARs are always memory BARs on
> >> supported eRDMA devices, so this case cannot occur in practice. I am
> >> therefore submitting the patch without an additional check.
> >>
> >>  drivers/infiniband/hw/erdma/erdma_main.c | 6 ++----
> >>  1 file changed, 2 insertions(+), 4 deletions(-)
> >>
> >> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
> >> index 49dd79e7fe51..c5dfb8109067 100644
> >> --- a/drivers/infiniband/hw/erdma/erdma_main.c
> >> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
> >> @@ -262,12 +262,10 @@ static int erdma_probe_dev(struct pci_dev *pdev)
> >>  	pci_set_drvdata(pdev, dev);
> >>  	dev->pdev = pdev;
> >>  
> >> -	bars = pci_select_bars(pdev, IORESOURCE_MEM);
> >> +	bars = pci_select_bars(pdev, IORESOURCE_MEM) & ERDMA_BAR_MASK;
> > 
> > Why do you need "& ERDMA_BAR_MASK"?
> > 
> 
> Hi Leon,
> 
> Sorry, my previous reply went to the mailing list only.

No worries, I read ML :)

> 
> I added the mask to match pci_release_selected_regions(pdev,
> ERDMA_BAR_MASK) in erdma_remove_dev().
> 
> In fact, we can drop ERDMA_BAR_MASK from both paths. I will do
> that in v2.

Thanks

> 
> Thanks,
> Cheng Xu
> 
> > Thanks
> 
> 
