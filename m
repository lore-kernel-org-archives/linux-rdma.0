Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608539;
	b=tGetCimH9+yJJtnTEYGVcJ/HFdsehvjZF4jUtAvW/IA6Ax9Cinkys200U4LMKuoDeqpK
	 ILtdAEhRTTV5DkJRf6tEoU4Q91foZ8LQwnto+55wNatc3Z6XfKugGZhi58GKx3GA6Diwn
	 aw0DUOREiiOInab9yvLU+6fbFXRs8FkhwqdrVnPqNaJHrKponrJUAK+zhwhxflWKfIon/
	 /9L7diYXNwwdYsgZd7J9qbKL0jtLevn8txyUO1Bv/gLIdzq5Myv8XJNqRmrK+7LMyEZmm
	 +4LRXqrYjOyqiKCTQ/mEb5rAqPUpKpBPOwWLokpUwkDoFlFtuYxB7uKkCdhUYsJFMog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608539;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=ErlWw3cmPjRXSz7Pl0J0IVVvSjkCYPQzMJboDhx+Qro=;
	b=29ELgk/k8J51OmDPxf/utO16AGfX36zrUqCaVR158NCofalGBWKnm2OVTiMhOwND3/Yi
	 +pN7n10wFWuiwXF0zFJYNl6IMKJM6pWHOcascCYaZywDRuvESKWPhugADkTRa9BKtCBLW
	 vYa07iBEm80zpkHJtbG2fe0q3a9VLVIu99YPY8cl3xnvv24o0icoQDAGzOrpqQJKtqnjO
	 Xnk8a9l3UK6Yx4qI1eeY/h6nNeUGulHJK85oXr9KJv3YEadXNT9qJ/ZNfUVVhcT/z2K6h
	 M25TRwGeymLg8QtclJCFZDrpKuJzpkytTahVe9t6EJx+kdxfEkE+yhbxEz+vfsrHzWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=KYJ18qWF;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46001606A32D;
	Fri, 18 Dec 2026 15:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46001606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=KYJ18qWF
Received: from omf13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F12BE1A0867;
	Fri, 18 Dec 2026 15:42:15 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf13.hostedemail.com (Postfix) with ESMTPA id 8A0A82000E;
	Fri, 18 Dec 2026 15:42:13 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:42:12 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Torra Sowmya <sowmyatorra@gmail.com>
Cc: dennis.dalessandro@cornelisnetworks.com, jgg@ziepe.ca, leon@kernel.org,
 linux-rdma@vger.kernel.org, kaike.wan@intel.com,
 mike.marciniszyn@cornelisnetworks.com, dledford@redhat.com,
 mitko.haralanov@intel.com, jubin.john@intel.com, dean.luick@intel.com,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] IB/hfi1: Remove unused trace events
Message-ID: <20261218104212.0d438fc0@gandalf.local.home>
In-Reply-To: <20261218063927.5062-1-sowmyatorra@gmail.com>
References: <20261218063927.5062-1-sowmyatorra@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 8A0A82000E
X-Stat-Signature: zzubb3bymariu3tpyg968gumx86bcxus
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19I3m1qCkbyL03/haDN9vE6Y3YKMDcXeqo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=ErlWw3cmPjRXSz7Pl0J0IVVvSjkCYPQzMJboDhx+Qro=; b=KYJ18qWF6RDpp3ee4y1sBgs6tLr0yKs4siu1Q9CRMlC/JcgFuWJLJ0uTUu0msiBACCEk8FkZo1XGeATLofvIHKx1fojBRq6MdqOP4kCkKl280YfvCyGaSS1VR3j+Xo92MfdZ8jv7zDYKx5FYaPw2Avx96bo/AjYYIhK4IXqo9q4=
X-HE-Tag: 1797608533-588490
X-HE-Meta: U2FsdGVkX18q6DU90hDS+nZ3Okgi0dglzTYJBdaG/9wkoFDQ80uTQ1kbpa0XBEV0ZBF4KRncLJdoi9lMTnYjsHyiRYFXe1ngivncbZAJU/DsL64Rn8vEXJJi0qcxhyyeTZYvaOoxHpdgkxGxSlXJ85gtGiQVR8x+CE7gUZJCcjuiB2coGeCo12jmLnHmRmltyKCWTpkLB10gl6Uk1SAL0BnbjXQ8zx19aWLUBJ9212eglC24nEzeJFT4Jf/ihTipVRIVUWVSzW/wX/u3Y/RkNIk/z6zHN6lz9+OxC2Ki++7T22o5yVjek5ZuRfLBxZgSSc/lrk4JDsqAQT84X6xRGdRlITk7hNW0v0aocCfwlqpp9T0w/YtiUGBgIa6a9nyzcYiuS+IXZ/wu/cd8WZRNPg==

On Fri, 18 Dec 2026 12:09:27 +0530
Torra Sowmya <sowmyatorra@gmail.com> wrote:

> Commit 4bd00b55c978 ("IB/hfi1: Add AIP tx traces") introduced
> hfi1_txq_xmit_stopped, which has no callers.
> 
> Commit 06e0ffa69312 ("IB/hfi1: Re-factor MMU notification code")
> removed the caller of hfi1_mmu_invalidate, leaving that event unused.
> 
> Remove both unused events.
> 
> With the tested x86-64 configuration and
> CONFIG_HFI1_DEBUG_SDMA_ORDER disabled, size reports a reduction of
> 2522 bytes in trace.o: 1386 bytes in text and 1136 bytes in data.
> 
> Fixes: 4bd00b55c978 ("IB/hfi1: Add AIP tx traces")
> Fixes: 06e0ffa69312 ("IB/hfi1: Re-factor MMU notification code")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve
