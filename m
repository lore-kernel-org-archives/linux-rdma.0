Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327333;
	b=USusP96axlX1dAYOxNkkyXXaUrvgCmPLuvapTdkQcCyJABSzvco2fF+LUtdq7sn2bDTk
	 tDYa5r/NWCrz2P5xOm/WVLHaQ66sLt/atZAlYXD5sJjvDPkn3m8m+rzG0TInckocuwdfd
	 QlgJb4DS75S/BjR+T/QnXfpR6H/rhzyBX8SEUeZeYf+RMzuA1OrZvtMa9Ich7X008hq2N
	 DWBlQpNWPhhcBar1lj3FGPxP3kUbkZrzn7QJKssm/bFJVhyhQcBCHV07YMhd4+MjdmK+G
	 mi/GPrqIe4eyM95kTbmHAHOO1BqYxWex7wE1P873YIh+E4jLwzTntjF0VBDrrQ8w9Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327333;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=msS0el1wtyZudQYEI8/52opYkLh1aZ3RU9YihUH2Hd8=;
	b=IGCGF9Y83jzlWe2GSCsHrLYeUn2zuXN9HN4icQxtH1VfrgXL6V3ni9yHoVn9Z8T+rEMp
	 l2sXc2wcedStE+SI9KkkVMuJzSt7LucMC6LintHRaNa1rgd17yK9aLocMOyLTH29vn653
	 9eGT6Z71wntbYD8HmuT6pbNJe60mabhYjJPhCNgHta53H5580imylB98lNWLVbUL13Rwi
	 D2yS7F0MvdnNzoAm0Jaz77Bsv/45vVtCLWfNxZWw9aMR65SwN/pXE4ZhwAATQ7ocDejly
	 Ts2R3NVyreeUJ0LlkeFzQ85J8nYosyRalReJk6zIrc/JeLHjVdpiNONE39lTQ9yrZKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xh0xoVN7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A66606A332
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 19:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xh0xoVN7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 407F41F00934;
	Thu,  3 Dec 2026 19:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327332;
	bh=msS0el1wtyZudQYEI8/52opYkLh1aZ3RU9YihUH2Hd8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Xh0xoVN78mVQ/IK5WGikhiZYtypHNaUeiiJWSwmNawH6v+JhY/q7YHk7b146OIUzz
	 mxh1tureDgEK/4TxmPtE3llXTl/h6DiS9G1/CPxtAxRZP8fXgX4Ne0GwhN5atxUv12
	 8p1Pm4TmT0RQwvh5zvnSZ4xLlWhLEyhW9UY0jzzavYZj9s/ibuQOsbl/3HK2LxhIdx
	 IYvm3WziAb99fXJv1+fJsVZHxtxHzkIm+alk03l3+Jhuf8peWo51jxaJ9Qd2ITY3hc
	 +XUw8I9FZn2pcq/gUujVU8HqlKAvQSxDCMeIqn8/TRKvyzY+oMCNPD1iIlPHoAQs64
	 zmV//q7MYkXsA==
From: Leon Romanovsky <leon@kernel.org>
To: linux-rdma@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>, 
 Michael Margolin <mrgolin@amazon.com>
Cc: sleybo@amazon.com, matua@amazon.com, gal.pressman@linux.dev, 
 Yonatan Nachum <ynachum@amazon.com>
In-Reply-To: <20261202164210.4904-1-mrgolin@amazon.com>
References: <20261202164210.4904-1-mrgolin@amazon.com>
Subject: Re: [PATCH for-next] RDMA/efa: Report device node description
Message-Id: <179632732957.1066637.7081543840329615257.b4-ty@b4>
Date: Thu, 03 Dec 2026 21:48:49 +0200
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


On Wed, 02 Dec 2026 16:42:10 +0000, Michael Margolin wrote:
> Query the node description from the device when supported and expose it
> through the node_desc sysfs attribute.

Applied, thanks!

[1/1] RDMA/efa: Report device node description
      https://git.kernel.org/rdma/rdma/c/686381a0b500ad

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

