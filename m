Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363451;
	b=pHx2BgO+xYUQsShF0B3JfsQiwslK2ClKZJe5h8V9v34z5ztnjwcGfc6ahGs63vstKP00
	 Iw6tq6ljJ9nTGCw494KLShIMYnQI5R6KGVSAGPDLtWBFlZaloUIwF5q1AE3l5g3Yy3bsY
	 X6m7tkFKTfo8BbaM6AuzCfIP4+bw4POdgotAU7NgAREFTP3tJZHPqXUAuaOJ82mNrD8w+
	 O+BvdHSU4hhQLFmDaj5cjdTdfa3gYEVc6m8CWhnbRyEsvqX0g7Eunab4WYnYSTykPIyja
	 Ul0srIT9IYRK0CfJwXw96XRoJN8uNSqcrZlzuOtiXqZHeXDE1aTjX+HjvWJFrR5KdNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A1t+rnKPTlmz4AwALGVKnhQi//fO/K786W4re7g/fyE=;
	b=CE87zkg0CBIJ2nbl+i/740EhT3iK4G/jNl8fm6QG/3aTG+q26JtumUrLTXQL/oPPPPDx
	 GSFEVEVB8q3z7mUBltHDQdj9CjY6wZOVAZCaSoID7wzJtbsMvf0j3QdMnob66FzJNz690
	 J5xze4T59keidIf3a5+1ohbO2q764lk/4L36RqzBZQkvyoUZbF4MDBeaoFC/7S5+CfkEu
	 WMPfa5TBKPyy8OaR+yCQ5DNFgBbzRhVRpflT/WlbvtGb7Y3UYL3gPbPiD62B6OgrDTjUN
	 L2GyxE2xZhRy8m9mB9lTpxwF2/xCyZqYGiYXYTOt6o/6w2Gujl4ToeYrglYNtUaPKkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+sEZGhE;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DB2606A33E
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 05:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DB2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+sEZGhE
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-377157fde7bso239655eec.0
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 21:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363450; x=1796968250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1t+rnKPTlmz4AwALGVKnhQi//fO/K786W4re7g/fyE=;
        b=a+sEZGhEuwfgkv39sAKwrjIP5KcccCdMUODevih8BX/dVSR44fzNKPx9g+0vu8SRSH
         awjIkxHjTNSc+99JaUoEEqQFeT82y3RYSUZaof/hOWTs0J9FcpHxkpN8nYmceSwe8k4Y
         DZ+eGdlGR1S0C9k1Cu9atyGUqlhi++6HiZ9CEx5KpTCT3ptFhOBKGjhWOs+vtDJ0V8Mq
         yj6+mBhcyexdMPOjY8mVr+PBUHhRX/WitTYlwYDU4f9xERDYDufbXV7wei7mDpKmnr3J
         xRc+Kbb2V7FhZMRlpq3P9Hz4wp2qL5fjdJk75FO5nh8SbNFRevKfMk3lqiby5vP/OR0y
         R/cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363450; x=1796968250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1t+rnKPTlmz4AwALGVKnhQi//fO/K786W4re7g/fyE=;
        b=0Zyyw5sLFOG+BKTGzz9nfixZiNqfYFgNM6MNuITjFJOtSklxyMaqVajOfLg6uURdeG
         LeDZ9GhoYWbAsKz68qiIV5nzQLZn8yueCQSRhfSc/0m/2v817rFXtGGsZ1vHAUKn/wQY
         x6ycGjSo/1ToWDeh3oJWETmHyLcSGiULqgzrtAeplvyj4g4JnOLRMvXQzRWcqNj39uTs
         FfH9mceDpBq/wU/4hM9767PxJrSCsNxs4ZUKHlWbgvLpMA8CRA9uerjWp4ISYOPdmhpl
         X+wE1rRmOOlP0WxfmhhUJZwtz/ZRCEMHYKCceX+0icUdqheskE56i+5N6qea1LNFYDfy
         rF3g==
X-Forwarded-Encrypted: i=1; AL+hErG75+jGVy0YZeqXckZ/G4+9TGAOU84MjbJw/E4yr2ii1F7WWiG6yMxeUT4ibdqaOgfASBXeWiMCYdGj@vger.kernel.org
X-Gm-Message-State: APuU4Z9dhEHTSEx5HDVMd8mpHM9QK3tt4Z9NtPKE7SedgfPB8qbcxmBr
	sZ/At/qn8EsMmcSHJR/br+RZo78pm3bFnsgQaMg6KISCFm/hzModefoj
X-Gm-Gg: AZFdTZfEarUKa83QV9SDSNP9IM4rJDx4yArNHYPO1WBhzuBHy+KmxP6NdFUFRaUTTVk
	XH1Udb12lzGPquM34dJaGR8E8tRkl9nnAS3chVNJkf89fL5LUxIXCsZCZD6LCFk+X/XB/e92ZhH
	D0cdPhATv9lwngsC2bxvuLgDa4GWtEwskvPqlclyqrZr6iYCUamGHKkiUqAYuex9pPaJugCSbWJ
	sO5mr2d81r8Gg+2wtMgWBpnw1sRPnFq2Y+4K1z0JIyT3Hfoo3E+djkU4cIZ0agDOKVzjHBLLNYq
	JhQ3vqrVNK52Pbej9Pd285b7q8SfYfnLyAov+fjZa/w993MJ4q5IU33qmezoR3Wvtteu45O/AE8
	nTTR+6miUTjmgz4S47C73V/1FpTeYJyn+0ZoQ3fmJ0JfjeGojwYb8HDCPCbTokc3TcVz6vB9LGo
	C4N/xpgUFyGDNMlTGZ07sHlEXeHChB/0KwEuajKwcndMYQzYJ5EoZlXlyITwEdTExHmV7oTJkpT
	39bnOMZlkjtMpHKtVSlZqDx5hLZgxfH06VktU/eFuxUcL59z1PsRdUYTRnaGlB8FKw7UkGjz/N+
	a5VZGTkm6WiF6qhF8HYIOZ/XQa4SPn7hPzJkrPYxns4GcgUrP/z62VEY
X-Received: by 2002:a05:7300:339c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3875201916dmr1213837eec.4.1796363450108;
        Thu, 03 Dec 2026 21:50:50 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm3745822eec.20.2026.12.03.21.50.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:49 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH net] net/smc: close non-accepted sockets without holding the listen lock
Date: Fri,  4 Dec 2026 05:50:38 +0000
Message-ID: <20261204055039.1895267-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1bf819d9-fb9f-4f6c-adf2-4b289982fea6@linux.ibm.com>
References: <20261202175908.4136866-1-zhangjiayi1014@gmail.com> <1bf819d9-fb9f-4f6c-adf2-4b289982fea6@linux.ibm.com>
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

Hi Mahanta,

Thanks for the review.

On Thu, Dec 03, 2026, Mahanta Jambigi wrote:
> 1. Say why shutdown() cannot race. [...]
> 2. Spell out the queue locking while it is walked unlocked. [...]

Agreed on both. I checked them against the code: smc_shutdown()
returns -ENOTCONN before smc_close_active() for SMC_LISTEN, and the
only callers of smc_close_non_accepted() pass sockets created for
incoming connections. smc_accept_dequeue() also walks accept_q without
accept_q_lock, so the "nothing is added" part depends on the state
check that 185a4caeecab put under the listen lock. v2 adds both points
and the backport dependency to the changelog; the code stays the same.

> One minor thing, not for this patch: after this change the
> lock_sock_nested(sk, SINGLE_DEPTH_NESTING) in smc_release() no longer
> describes a child-lock nesting for listeners.

Right, I will leave that for a separate cleanup.

Thanks,
Jiayi
