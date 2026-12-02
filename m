Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183461;
	b=joUhPw5pkMzKWYNclADWryrzHrMOV9Yr/pB/KpQEGU4Yh8avM4ReJgsweYNK5FGU+JKO
	 JqP81m77JjkGZxdnzQdGyuCX2fvQQrBq2249dB9Co5Kjdbppc9kZJX9xrUCMNdfzBCYpq
	 kifIsHlolkd7pg8Al9tYmzfvVgrY9lSqEA+BE8E7+5hTBO7eZoBDpU7pFuFgurgJm57AI
	 B5Xgre1r6t2G4na/PYfjMLbkAyuJvyP5yOx2c0GAqSkAGhVMo9PRNJ6MUhe6tCTyz6jbV
	 vtfz+BCl1tqbPxoD+1jXYG7/ztubT77u0K6lZG9C6OctSkXR7K0uIqAcMEZAI+zlDRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183461;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ROqxQ2tcG5z0kC7s5BxJdkUI8rTIpw6YQyGtr7sCCFg=;
	b=FmpJAWsuT0PoIhOaQS7MMZjOAmQ/YOWf+bytT5JzKR4W0xstrAOqjFawWNDLS++Wf06o
	 x9N2IQbjz6oT54yVIUV/SmuvwQ1JVCdi7eYZiMz2mot845Tkn1UOqVmHG5HO/m3PTm61y
	 KSoHt1b5NPBjPvPD4JAq1u1mPdPlV4/QPrKiA24URw9TYIC0F5uKOr5hGBPbJyWRLq4sE
	 EGnoy/Ojr8iWHTajZBwCj1FY0YGrqQsQamLKprZg4jBlwXmUW8NGzKcSBcFqefeoU1qNF
	 Qzn8c6TQTFs3SJdb5Hau2lkvxYg+2ME0QmoPyOsNX6N3ikAVKasIEqNuMWBrPIb9xmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DBF606A32E;
	Wed,  2 Dec 2026 03:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DBF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 934f8cf6ee0311f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f5147117-8b8a-4e7b-a7f5-4e7f0824ece4,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:0a0710b604c05a538589bed1cf6aa768,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:0|15|50|99,
	EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 934f8cf6ee0311f19a56ed5b684f684d-20261202
X-User: liwang@kylinos.cn
Received: from [10.42.16.85] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liwang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1329825053; Wed, 02 Dec 2026 11:50:54 +0800
Message-ID: <a3cc57e2-5129-4d5f-8422-9fe39b4ff96d@kylinos.cn>
Date: Wed, 2 Dec 2026 11:50:51 +0800
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/5] fuse: don't take a lookup count on the root inode
To: Miklos Szeredi <mszeredi@redhat.com>, fuse-devel@lists.linux.dev,
 virtualization@lists.linux.dev
Cc: German Maglione <gmaglione@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-4-mszeredi@redhat.com>
Content-Language: en-GB
From: Li Wang <liwang@kylinos.cn>
In-Reply-To: <20261201105855.430993-4-mszeredi@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Miklos,

On 01/12/2026 18:58, Miklos Szeredi wrote:
> The root inode is not obtained through a lookup, so the server holds no
> lookup count for FUSE_ROOT_ID and must never be sent a FUSE_FORGET for
> it.  fuse_iget() increments nlookup for every inode it instantiates,
> though, leaving the root with a lookup count of one that does not
> correspond to anything on the server side.
> 
> This is harmless today: the root inode is pinned by sb->s_root for the
> lifetime of the mount, and the only eviction happens from
> generic_shutdown_super(), which clears SB_ACTIVE before calling
> evict_inodes(), so fuse_evict_inode() never acts on the count.  That
> makes the invariant depend on eviction ordering rather than on anything
> explicit, which is a trap for future changes to that logic.
> 
> Drop the bogus reference where it is taken, the same way
> fuse_fill_super_submount() already does for the duplicate root of a
> submount.
> 
> No functional change.
> 
> Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
> ---
>  fs/fuse/inode.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index 344fcb55a64b..7849cbbdcab6 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c
> @@ -1085,12 +1085,23 @@ dev_t fuse_conn_get_id(struct fuse_conn *fc)
>  static struct inode *fuse_get_root_inode(struct super_block *sb, unsigned int mode)
>  {
>  	struct fuse_attr attr;
> +	struct inode *inode;
> +
>  	memset(&attr, 0, sizeof(attr));
>  
>  	attr.mode = mode;
>  	attr.ino = FUSE_ROOT_ID;
>  	attr.nlink = 1;
> -	return fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
> +	inode = fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
> +	/*
> +	 * The root is not looked up, so the server holds no lookup count for
> +	 * it and must never be sent a FUSE_FORGET for FUSE_ROOT_ID.
> +	 * fuse_iget() incremented nlookup, though, so undo it here.
> +	 */
> +	if (inode)
> +		get_fuse_inode(inode)->nlookup--;

Just a thought: fuse_iget()'s semantics are simply to look up or allocate 
the client-side inode by nodeid, which does not necessarily map 1:1 to a server 
lookup (for example, fuse_get_root_inode() and fuse_fill_super_submount() are 
local operations and do not issue a server lookup). It might be worth considering 
adding a bool nlookup parameter to fuse_iget() to control whether nlookup is incremented, 
avoiding the somewhat awkward nlookup-- dance in callers.

Reviewed-by: Li Wang <liwang@kylinos.cn>

Thanks,
Li Wang
