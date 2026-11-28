Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795901324;
	b=MNaKhp9FNWqVV0ybqCLfz7nEm8f/L5KV4Z6spKBr4kBuGNqpLrcGLmLDFnd3mCfXUyE3
	 DzE6SpqGvBtA0NWqgINFlhbwG4CfAbsf3y762CGHu2JVest+J+rRzFSohhk00HNjEr9Ji
	 /08w3R08IzhFxaiwcAjI+RgKMmh/sGyu0x8vxamLbm+LwhpimUgvF+6VyuP1z21Nuv1Cn
	 VYHoo8iD33+fLtrRoVQbmij3orpq7EHNPfD9OxLEasWtIhy/v6HXDNlznnvGZp6yjqtOc
	 h2hyqFTyKwTPsartPLhAiccGxTp2J0fEM3u9L33gz+oTU8UH0Pb73bX5JEo3vT9tV9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795901324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hFOCZcSYTWsx3YZH9Zv/NMs4CquYt+PTZ517HZOjZeA=;
	b=weGjsA3KNnaS7rxSLyeYrIdHmhOZhEH+ZS5FH4vO6d6kisGbdUkq9MJ4AJfHFAtCuT3g
	 D0niD0eWaDHQfCYBkvyrvO+vsVIyWF5DgJzxk+OgegcZsfMA/3ma+hIbOAsbOZxUbe/OG
	 cA4ecWG/B+09RZZaItrdXkscd5qg1h/lfp3YEshpxQ0bD6nn+GUcGgvJGVsQybTwaR9gf
	 bp8IHQ7L7NNOOJ9txIjXvzz/Ef5ktA/foXk4Lwd8iZH1AryMGz6tr8jg85DzXsV50N2yg
	 EbiVBeNKigndvQBhx8ddyHytBdgH8aSESbrzQZoZjWGBvKYyOCqdckgEr632Y7VtRTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=eUk+ed5i;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826A3606A330
	for <linux-rdma@vger.kernel.org>; Sat, 28 Nov 2026 21:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826A3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=eUk+ed5i
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-386d1859e1cso3389077eec.0
        for <linux-rdma@vger.kernel.org>; Sat, 28 Nov 2026 13:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1795901323; x=1796506123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFOCZcSYTWsx3YZH9Zv/NMs4CquYt+PTZ517HZOjZeA=;
        b=eUk+ed5iedn+RHHuIC6Q0uQ79rjx4AhUEYOxxbnb/yq8+nWb5D4dgGoK9HJtEchFcl
         tUgG5IiLuqQqhKhN1af0PLHWlrNK4pGYRP4LgQuMakBrMDjNRYq+f3iG48hRShZRsdFO
         PgMjY7D+0KCUNpLEVD9Zj8o781sn5PzxAqCsKFz6uAXcANH32CEor8qSFNBm6RCOwEAR
         exlLMyZ6KxIfhZCs8AKON/w+zrWvvRQ7zdgalXZg+GUE0OGOIfiEMwYmffjNA02MRuUu
         6jAY2YzTfPyK36XxuNR02q8D9D9FoW8zBDDxndhOWLJCTQHgW5fyBZ4UQp3nNNPD+/Aj
         /EUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795901323; x=1796506123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hFOCZcSYTWsx3YZH9Zv/NMs4CquYt+PTZ517HZOjZeA=;
        b=dj33BkFn7w6CUOKCv6V+/WOHRVRq5rKcrB6qfXrIt6FmysZGogFO2LQNp4qK4g+R6O
         lpRll0bfN2oo0SQhFGrUwZF24yUAayaeYgm0xJA647IxCCbH9k0HBowYcXyp3Mr3piRZ
         uvmkpeTH4MP+R7o6RwyPXS8vF6mX/ipgqeD3bZPekhekfMO9JX4mash8YO6OH17AttKp
         wV87I0NNCEw/1zjr/ly7Al/vCGzNgf1PCASyPQRdG/PaXc/ttZ2R/G4RoaxrFmdIcOxV
         Wbc6Q3Eu8ZSGvThYUOlkI1zm9IKZHUXRgDdzeo3/IGf4OGITzg5D1D5hmqQpZb+t0mzO
         BRUA==
X-Forwarded-Encrypted: i=1; AL+hErGqlYpWGaJ8NGKruv4NHuAeb6HeZ0NYwb1OmCHAM6mhW92FKW4/8spvkVIPHV7n0E+drnb0m1WEFhsS@vger.kernel.org
X-Gm-Message-State: APuU4Z+t7YDXyCupG3eGtdtKz8qdk5df6hBZJ81fygSRv4+YG1/J3dAH
	OUtma0euPGtcIh5s/G0D9PN4rcIBzNHO173VlgBOnAJJLXjbIIV7ULG0VNaMZI3hLp22sOMfPOa
	Q3UUyB2OiGmyXRpg/XTTV/m0yHBKl+1P/Xws0oqn+JKDNj0ut7P+I0wBoisKbmN/vH82ZrqFkCJ
	0UKw8LCBkoAq2YIp98YY1+iKD0T7qIQsmiQ+9o6NSpN0dFjQ5mrSdFzudIHP260qNM/Fip8toW/
	K9is7JjsfLqbB+C3rBOYZtaMBxj
X-Gm-Gg: AZFdTZcUrAC+KqnS9INzKqOV0R5wQ209XG8/fdolFUJlIRBn6yhVSCi/CmcxF5Sy2TB
	Bs/tZsk9mx0S09ntUdT5+Ic9qYCooqTniGwxUhCSKXUTW2qFuQ55gesK0On77OaXbTfwbYQzZB0
	iv3LcwofysUYKSbDpKuY3VWG4sxUu2fDmHxQcLcq9+j7fw7Ll9rx90Odgmp3vFaJD/M2ozCSWkW
	5Ix6Hw6McfIm3S3pziNNGiFAAQ4kceH5/B7P/KewvQWTSVzpuotwuk9Q4ZBNXEGzuLEGYGhtysK
	EtUwWv1txqz6Q6zFgnKMIbYTMXAXGSuULhh7D3CRbZkt81nVkcaWUlUOEEi7hVMySmVtM8p1QFn
	mDJ61CEQg1m46JdRd/NWR2Dtz7Sl1iHfeCgsYwHk=
X-Received: by 2002:a05:7301:dd8e:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-3866c8ebd4bmr26842985eec.12.1795901322397;
        Sat, 28 Nov 2026 13:28:42 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385617ecc68sm4318007eec.0.2026.11.28.13.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:28:42 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 5530134031C;
	Sat, 28 Nov 2026 13:28:41 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: Li Xiasong <lixiasong1@huawei.com>
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	yuehaibing <yuehaibing@huawei.com>,
	zhangchangzhong <zhangchangzhong@huawei.com>,
	"weiyongjun (A)" <weiyongjun1@huawei.com>
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
Date: Sat, 28 Nov 2026 21:28:41 +0000
Message-ID: <20261128212841.2101295-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <3e8628bd-2171-4e70-b448-4feb8a7e9eba@huawei.com>
References: <3e8628bd-2171-4e70-b448-4feb8a7e9eba@huawei.com>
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

On Thu, Nov 26, 2026 at 08:20:21PM +0800, Li Xiasong wrote:
> On 11/26/2026 4:29 AM, tmenninger@purestorage.com wrote:
>>
>> I'm still working on a reproducer to give you a tested tag.
>>
>
> Thanks for working on a reproducer, Tim.

On v7.4-rc3, over pNFS/RDMA with one MDS and one DS, under sustained
reads, restarting the NFS service on the DS consistently produces this
on the first restart:

    refcount_t: underflow; use-after-free.
    WARNING: lib/refcount.c:37 at refcount_warn_saturate+0x68/0xb0, CPU#4: kworker/u385:28/21602
    ...
    Call Trace:
     <TASK>
     rpcrdma_ep_put+0xec/0x100 [rpcrdma]
     rpcrdma_xprt_disconnect+0x400/0x4c0 [rpcrdma]
     xprt_rdma_connect_worker+0xd4/0xe0 [rpcrdma]
     process_one_work+0x1cc/0x420
     worker_thread+0x1a8/0x330
     ? __pfx_worker_thread+0x10/0x10
     kthread+0x101/0x140
     ? __pfx_kthread+0x10/0x10
     ret_from_fork+0x2a5/0x360
     ? __pfx_kthread+0x10/0x10
     ret_from_fork_asm+0x1a/0x30
     </TASK>
    ---[ end trace 0000000000000000 ]---

After applying your series, I no longer see the underflow;
use-after-free. This is fixed by your third patch since the same WARNING
still appears if I apply only patches 1 and 2.

There's no device removal in this setup, so it's presumably the
teardown half. In the controlled run (3 below), the failed connect got
a DISCONNECTED event without a prior ESTABLISHED, so the put in the
DISCONNECTED handler had no matching get.

This one hits on an ordinary server restart. Since you're splitting the
teardown fix out for v4, could its commit message call out this
underflow on a failed connect, and could its Fixes: tag point at where
the failed-connect lifetime bug came from?  3/3 currently carries

  Fixes: 3f4eb9ff9234 ("xprtrdma: Handle device removal outside of the CM event handler")

which is the device-removal change (v6.11). If I'm reading the history
right, the unbalanced ESTABLISHED get / DISCONNECTED put came in v5.7
with

  e28ce90083f0 ("xprtrdma: kmalloc rpcrdma_ep separate from rpcrdma_xprt")

For the device-removal races the series describes, several thousand
unbind/rebind cycles with varying delays never hit the described bugs
on v7.4-rc3, so I threw claude at it.

I now have reproducers for the failures each patch addresses, and ran
them against the unpatched code, 1/3, 1-2/3 and 1-3/3. Each failure
reproduces until the patch that targets it is applied, and not after:

                                       v7.4-rc3  1/3   1-2/3   1-3/3
    registration vs. removal           FAIL      pass  pass    pass
    removal callback vs. unregister    FAIL      FAIL  pass    pass
    removal during a pending connect   FAIL      FAIL  FAIL    pass

This reproduced with rpcrdma.ko built out of tree for each variant, so
every run used the same kernel. NFSv4.1 pNFS flexfiles client with 16
RDMA data-server connections on mlx5 (RoCE). Removal was an unbind of
the mlx5_core.rdma.N auxiliary device from mlx5_ib.

Races 1 and 2 required a diagnostic patch with one-shot, time-limited
holds, placed only where the code can already sleep. Case 3 needed no
hold.

1) Registration vs. removal (1/3). I held one rpcrdma_rn_register()
   between the RPCRDMA_RD_F_REMOVING test and xa_alloc(), until
   rpcrdma_remove_one() finished its walk.

   Unpatched: the rn was published after the walk with REMOVING set.
   That endpoint was never notified, connected on the device being
   removed, and rpcrdma_remove_one() sat in wait_for_completion() until
   I forced the transports closed.

   With 1/3: remove_one blocked on rpcrdma_device_mutex for the hold,
   the rn was published before REMOVING was set, it was notified, and
   the unbind completed on its own.

2) Removal callback vs. unregister (2/3). I held the walk just before
   the first rn_done() call and force-closed that endpoint's transport.
   If the owner reaches its kfree() during the hold, the diagnostic
   patch quarantines the endpoint instead (poisons it, does not free
   it), so the walker can report instead of calling through it.

   Unpatched and 1/3: the owner unregistered the endpoint and reached
   the point where it would free it while the walker still held its
   rn, so rn_done() would have been called through freed memory.

   With 1-2/3: the close blocked in rpcrdma_rn_unregister() until the
   walk moved on, and the callback ran on a live endpoint.

3) Removal during a pending connect (3/3). I pointed one transport at
   an address that is routed over the RoCE port but never answers the
   CM REQ, waited for the connect worker to sleep in re_connect_wait
   (re_connect_status == 0), then unbound the device.

   Base through 1-2/3: the removal callback did not wake the worker.
   rpcrdma_remove_one() waited about 78s, until the CM reported
   UNREACHABLE. The failed connect then hit the same refcount underflow
   as above. A DEVICE_REMOVAL event was delivered to the destroyed
   endpoint, and its rdma_cm_id was never destroyed, so
   cma_process_remove() waited forever and the host needed a power
   cycle.

   With 1-3/3: the worker woke with -ENODEV within microseconds of the
   removal callback, remove_one finished in about half a second, and
   the device rebound normally.

I can post the diagnostic patch and scripts if they would be useful.
I'll rerun everything on v4 and add a formal Tested-by on each patch
then.

Thanks,
Tim
