Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500766;
	b=EeLt+/91Mo9n4Qdsrmvqt0fZxgBN/1bwYgnNCPDVeL6OaWG3uBnHmVPICY2cDm2HXKq/
	 0tCD+QV9SknJFis/vfrVj/IkcVzHg5qKOJnT6sFU2tDMke9bTVi2KIfDnvM5wZxFHSGqL
	 eqkI9I2P28WuwzYaBCT1o+4eJU0YCYYJKl1MHFNLVguwNVEBmHO4BBHmAuJcavHPPAL1A
	 CaY2/UjJh9NKhhjkmkVOGx0vHG0H1aYP8BOs66tYveOWG+/GApHCJQm7HRbI8d1eCORPP
	 5xAJOUdWj6SSA/VHMsN9ODft9EmzPrA+3XKtkxKElyxDlZ8+fOIlE30dEmEcwDzGRSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500766;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0+eeIrlammgwThgo1s7/Q0qlSjDOGng30kzmftUgmAU=;
	b=JRMIYNTt1lWTmqRi+dqAs7RPuUmiKYZiWB2KDZnU6YZh58uo8iRs21LwED2IW39u0AUi
	 /UlSAfS2s3zeN2OyUnGtK1byOEbHgpgucjGX/xBL1EVuAJXrmevCxR3lMCNsaZ+yTT1W3
	 ig+TFyw8x0j+VzilXFrN/gjVKASUIdumbfx7aPxatOef0jkrLjl6vIQd0lLKto8Y/n8bP
	 u9WgQuhzKVXtroLD9Au0GURkxOk0kECIEKwdL5Qc7flGaqf9x+JJggcBbKml6nOe1U1E6
	 WV0ngCRdetC/S47d8EI7DW6iURb0dJOux6pKPyJ3jilhHosZQlxScYQdk1i61YpwTeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fO8vn7Of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55692606A31D;
	Thu, 17 Dec 2026 09:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fO8vn7Of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7991F00936;
	Thu, 17 Dec 2026 09:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500766;
	bh=0+eeIrlammgwThgo1s7/Q0qlSjDOGng30kzmftUgmAU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fO8vn7OfWmNPEHVGw/phiwWzbhv0JhXaKhTenAuVWOjC3y+9Ds+pTIjkgkyntXzYe
	 WIhbVIoEjW/hHBUiV3NLu1L/F4+7Z/yCZxGFzKiIbtyTkTfaXqtpTbO6V1alNhK4+h
	 Fk8F7KQkhWIj4kT6eKNdAOLr9PiB3/7mdIGoWUu8jeosztZ2E90gbtfgalrn9LAdJJ
	 8uCJ/+sLLSliDotw0xk55BjeJSzfCaO+ouVcETh0MYJa9UnyYRJAvSD7EJX7dRhb9k
	 QAJZK+u27WDEbwyv4heaCzVb8Rw6+c8uh/5vAxrTLEbsYzhSJ43w2vojG6jFBANTmy
	 hu7CUlUeqXr8g==
Date: Thu, 17 Dec 2026 11:46:02 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Zhiyue Qiu <zhiyueqiu@microsoft.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Konstantin Taranov <kotaranov@microsoft.com>,
	Wei Hu <weh@microsoft.com>,
	Snehal Sanghvi <snsanghvi@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <DECUI@microsoft.com>,
	Manish Awasthi <mawasthi@linux.microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH rdma-next v5] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Message-ID: <20261217094602.GP32164@unreal>
References: <DS4PR21MB5909E155F5458922C753F630BE532@DS4PR21MB5909.namprd21.prod.outlook.com>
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
In-Reply-To: <DS4PR21MB5909E155F5458922C753F630BE532@DS4PR21MB5909.namprd21.prod.outlook.com>

On Fri, Dec 11, 2026 at 05:13:09AM +0000, Zhiyue Qiu wrote:
> Enable MANA RDMA on CDX by depending on the shared GDMA core and matching
> the CDX auxiliary devices.
> 
> On arm64, ioremap() maps the CDX doorbell pages in BAR0 as Device-nGnRE,
> but pgprot_writecombine() maps them as Normal-NC in userspace. Using
> pgprot_device() to match the kernel mapping fixes the observed CDX
> lockup. PCI write-combining is unchanged.
> 
> mana_ib_query_device() reads the vendor ID through to_pci_dev(), but the
> GDMA device on CDX is not a pci_dev. Both MANA transport ID tables match
> only Microsoft's vendor ID (0x1414). Report PCI_VENDOR_ID_MICROSOFT
> directly so userspace gets the same ID on either bus without a PCI cast.
> 
> Set the 32-bit DMA mask and the DMA segment limits in CDX probe, as the
> PCI driver does, instead of in HWC IRQ setup. With DMA parameters now
> provided by the CDX core, this also keeps user memory registration from
> falling back to 64 KiB DMA segments.
> 
> Co-developed-by: Konstantin Taranov <kotaranov@microsoft.com>
> Signed-off-by: Konstantin Taranov <kotaranov@microsoft.com>
> Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>
> ---
> This depends on "cdx: Provide DMA parameters for CDX devices":
> https://lore.kernel.org/r/DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com
> Without it, dma_set_max_seg_size() and dma_set_seg_boundary() WARN on
> CDX devices.

You have two options:
1. Wait until that patch is accepted, then resend the RDMA patch.
2. Send us both patches as a series to RDMA ML with putting in CC/TO
relevant people according to get_maintainers.pl.

Thanks
