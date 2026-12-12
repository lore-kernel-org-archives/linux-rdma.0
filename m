Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067661;
	b=mE9MISKVpIV3XqRqKxTG/jl9UNh2dmf6V3smegfWR8bU8JpisUHwaw/vmXT83XFwstuD
	 8qV0zSeelNbNEEk679bR2loaxBAsqvTN5w4jwIuwGuw8KJAgAVQBAA74Le3EfH4sVSPaH
	 etMN1mY6seL1qkWQ0Gx7pCzFsla+NnjR8lbZXY2ahS13k1Be1ApNpYDuCGwtiReHD9Pt+
	 gTrfxLlxa8XgSzQec6wRjJ2iwuFVlc0akR/6V7zGj/xf9L2ekkPG7xznSzfswa0W2CbFX
	 mjJ9Ih3A5Rg5ckopaulouuNPstY34Bj7xw8YsVhrbMAvPhgtJ2UA2vVCRfl54PCuQ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067661;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=3paqJei/vfxaUtEhXhQ9DdMaG0YWEyMd+waGoSLO0Ik=;
	b=QPRpqHJREmvW9rI2SWwaF/fsD3zT2SnvY3hNs9MnhGP06OoVv02y911/CQ2SMUIKvwUA
	 9rxUhFVIZzNdL5iQd1n5SBwdS+Yg+Rs9tuFeSJ38PrhgPjEMUo6972PvPpANrFJO+XhF6
	 kKTGS7y0g9sz2IJj105pm6nRIicJWA8OprztTa/4B8aUJo4P5uQ/kz8I3ZK6ekrrUTgmy
	 iPrxXSUtwbHGVjxVEQB6s/AiUS6JCFoHQwTmrTc411I0vcCXh12kl0suTXCodx99p7lsE
	 9WwN6zOeL5MJIYRxb3CLanUiCsCbakAAHduhD9xKkuSkS6w4nr9D/NvFKb2AJyMmd6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=l2WdTYSr;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32B66606A329;
	Sat, 12 Dec 2026 09:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B66606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=l2WdTYSr
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 9D45820B7167;
	Sat, 12 Dec 2026 01:27:29 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9D45820B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797067650;
	bh=3paqJei/vfxaUtEhXhQ9DdMaG0YWEyMd+waGoSLO0Ik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l2WdTYSrqV6UtJcHhebGTteLLVaPtuicZGOVK7eIJDkH5WSpN8hpAAnGov+RMCeXX
	 SJk8GDfojx/7i7AS0PiuSKQM2rTNPfTHBLq7zX0HvpALtp3TMC1r2MVGY/Hpl70f/0
	 qxmK8gagNXxseD2Ks0yMoyhfNLusnNqd9fppRnxw=
From: Wei Hu <weh@linux.microsoft.com>
To: netdev-bot+sashiko@kernel.org
Cc: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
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
Subject: Re: [PATCH net-next v14 4/5] net: mana: support concurrent HWC requests
Date: Sat, 12 Dec 2026 09:27:20 +0000
Message-ID: <20261212090442.hwc-v14-sashiko-cr.weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179696993125.3148.11714177676022013089@kernel.org>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com> <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.4@linux.microsoft.com> <179696993125.3148.11714177676022013089@kernel.org>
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

On Fri, Dec 11, 2026, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.

Thanks for the review across patches 2/5, 4/5, and 5/5. The findings
are valid: the retained-DMA/rescan rework in 2/5, the synthetic
success return and rtnl_lock stall in 4/5, and the inconsistent
depth-1 fallback handling in 5/5 all need to be addressed.

I am respinning as a simplified 4-patch v15 that removes the
DMA-retention/rescan rework and synthetic teardown success path,
restores fast-fail timeout cancellation in mana_serv_reset(), and
unifies the initial and fallback depth-1 paths.

pw-bot: cr
