Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610548;
	b=Fib7frCdRHLLUCqpAgOi8byrl8Z/oeq4+52nKD0uCSs5CEGd4QLLkrz+HzfTt3MrPtU6
	 L2l5TcgcTJ9mYMfay5t2o7F4qGLSXrE6meA1/pvk65zFlE1+3tepip0YCLGz2N0uEl5Jj
	 4WWqjJMhRIId6Qs2GKs/5xmM5uegR4bFmhVgpAdkXiqb6KiuMz1dhK0DyOm7uYC6G4XrI
	 vUBVD/A9QGwctOaSUdltNyL5HngkgRCtpU/lOPtidZiliZGTadCTewWHaFt6XnjBG7s0U
	 mpVhPmfdpB9thy4T6T6QWNtDXKulMjXpX3sEh96MIdnTpfNYLhVQAL8wKoZfQpFFoxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610548;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=Vc7cLtzCIbzeT1TC+URkGxuh2dvvnxgseJdP060YGrs=;
	b=1kPTV++JxzHkdUnzHxNDbbpgMIeJmYNrGcdPHZZ7GfLRyXA1/0PP3VyYlmT64RHraA5c
	 PUaAhU41IueCNl81v1b+D46ozRph+/R38Wi7Uc/tUMEpPqI5FcrOvGJO73KXXSkA5Ee5U
	 a2PjSgC2hoaWmqZVY4ebHbxBOwe/UjVBLJgAmkY/FPSR+MhMNs0dZInLzXsqK8fRpQYxO
	 mFBS0ZUDj1Q3MJsNaPEmi2isCYKCadZhoeC7yTDZaHENbI9201kXKfBWH6oJS+zANFUeA
	 L7BqhNp486vgCDVUDcwHldCYS0t4y1t4tVUDu73rR5N2bL7H30Sasr5EPnw+2gSzt7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="W7BO/Rjz";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DEB7606A69D;
	Mon,  7 Dec 2026 02:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEB7606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=W7BO/Rjz
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 397BE20B7185;
	Sun,  6 Dec 2026 18:29:05 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 397BE20B7185
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796610546;
	bh=Vc7cLtzCIbzeT1TC+URkGxuh2dvvnxgseJdP060YGrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=W7BO/RjzSSOknpZD47Ajxknwuwp/77AQBwIE3NzMkCxQTi6JsFcCJxmO/oD3U9LoF
	 BJzw4f2aHp7NrRS9JjgvD7goZsYMT+0O6IMVXJqGFA6p4pguzVYA89CQ3cX7SEmggJ
	 GmploknMyb31iTVzukPdxGR2XOJcEW77ix+ZVrJU=
From: Wei Hu <weh@linux.microsoft.com>
To: netdev-bot+sashiko@kernel.org
Cc: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@google.com,
	andrew+netdev@lunn.ch,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	kees+treewide@kernel.org,
	kees@kernel.org,
	mawasthi@linux.microsoft.com,
	weh@microsoft.com,
	edumazet@kernel.org
Subject: Re: [PATCH net-next v13 5/5] net: mana: use the reported HWC queue depth
Date: Mon,  7 Dec 2026 02:29:01 +0000
Message-ID: <20261207014110.hwc-v13-sashiko-p5.weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179644540466.3146.14682429380154028120@kernel.org>
References: <hwc-v13.ab4ca86c3bf24a51ad8a84cc8a0220d1.5@linux.microsoft.com> <179644540466.3146.14682429380154028120@kernel.org>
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

On Sat, Dec 5, 2026, netdev-bot+sashiko@kernel.org wrote:
> Does this now fail the whole probe on the depth-one bootstrap
> channel?

Yes. In v13 a missing or zero initial depth or message size returns
-EPROTO before the driver even tests the bootstrap channel. Upstream
does not require those reports to try depth one. I've fixed this in
the v14 respin.

An incomplete initial report now skips the depth upgrade and tests the
existing channel. A missing size uses the allocated bootstrap buffer
size in that direction only. For example, if MAX_REQUEST is absent but
MAX_RESPONSE is 1024, the VF can receive up to its 4 KiB buffer size,
but it still cannot send more than 1024 bytes. If the bootstrap test
fails, its error is returned and the channel is not published. Checks
on a rebuilt channel are unchanged.

The host regression reproduced the rejection on the submitted v13 and
passed on v14, including the asymmetric case above and an injected
bootstrap test failure. This was not a hardware test.

Thanks,
Wei

pw-bot: cr
