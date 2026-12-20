Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778454;
	b=0UlzWi3ngE2s2Dz/CeODFJWM9EmjPxR8WQFgha7N8mHlOEjm9u4Sewnyk/gsC3fWEWDz
	 Nh4bhOB9p8bMhZceyb9rim/p4avIvRhhLGFDjXfGmyCw32dsOZcfOhnRxzaIrT8ze262r
	 AGRXbzQMUq6aD8WeKlOFk+fNzRQQzDt1483QHFipERcHLlzoHDf6zUEc8d/ay5Qxf9v7g
	 X04Pv9QbGciA7Bln+w5GemUAVNxTGSN/1XnTj5NpTvuIAn2JtB6XHZrzg+NoLFJuWoZUP
	 NT4jPGUlNlJMFwizfc4Xgjx/kbuteMOrDaH7oPUMga4ptGqVrTur45oo9rZwrH7ASWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778454;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=YEVMo0NZqFz1VRpTGYJc7pcQE5jxWzSxpvyAs5ikwH8=;
	b=iZNFp4K4yfy8fMOceWYVU01opX5HXsnimgjCpVhKT85JdnPx2dPUAWzojAUeSxcy6Dvr
	 o10KA3AT/iSrHyQ177PNGB3TQyIKDoj2G//bYVRCk+6IbxLQdA1BQ5+OKPIzRA0dce0Fq
	 ThrwBfIZuh/cpkTWnAdwPW+xhW1RrRiGXAdGzO2oSkf7CGkpJVqWLF2C2wuoAWAHnovT+
	 7FOq1JavBUd1ZHZEWkSu37esXTvB46t2ZC4F/BfdQW66DYK0EitwqNE1tDtcV1WP45w9q
	 /EqaEMMyL3noealTG9U/YNATwN0v2EkifFCf7Yxf7wPSoToYxcrG0XRfTGWjbYqoyFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=GBb0HISW;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32799606A68C;
	Sun, 20 Dec 2026 14:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32799606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=GBb0HISW
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id DC65120B7168;
	Sun, 20 Dec 2026 06:54:05 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DC65120B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797778446;
	bh=YEVMo0NZqFz1VRpTGYJc7pcQE5jxWzSxpvyAs5ikwH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GBb0HISW49GjKZrIPinsFQ5nV/zoBqZtqDcPdAApkYnKpGIRzOj0h7rAfxiZPWoH8
	 ftg7dIi/FqwT3LNg8dxIJNPKF+7UQm0Uf+XYU/Gh/vyl7Ls3wB6RKUMZEQcHStjPbZ
	 EWpYosTfVoGFXIPMFQW9ze9HSvkNFeHjeqBJ7oPU=
From: Wei Hu <weh@linux.microsoft.com>
To: netdev-bot+sashiko@kernel.org
Cc: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	weh@microsoft.com
Subject: Re: [PATCH net-next v17 2/4] net: mana: give each HWC message slot its own completion state
Date: Sun, 20 Dec 2026 14:54:01 +0000
Message-ID: <hwc-v17-sashiko-reply.2734944c348ad250bc89a6d56bbe5f79.p2@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179772750679.3147.10467835053543525919@kernel.org>
References: <hwc-v17.47d894491436d81db492091cf21791e8.2@linux.microsoft.com> <179772750679.3147.10467835053543525919@kernel.org>
Content-Type: text/plain; charset="us-ascii"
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

Thanks for the review.

> Is this patch only preparation, or does it also fix a use-after-free in
> the current single-request path?

Agreed -- holding inflight_msg_res.lock across response copy and
caller-buffer withdrawal (and reading status from the copied caller
buffer) also closes the existing single-request response-copy/timeout
and DMA double-fetch races.

In v18, we update the commit message to state this explicitly, while
keeping the commit in the net-next series rather than splitting out a
separate net/stable backport because the per-slot completion and
reference-counting model is tightly coupled to Patch 3.

Regards,
Wei
