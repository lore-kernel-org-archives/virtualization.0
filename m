Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197310;
	b=UQcDg/Mr6eaLsfUwG3oXX2gNT77TzADnVYoQkzgeiAoTDG15dFhsqFQU3/IImPeB4SM/
	 DmpR24zzXA3R5j2C1DPrw2/DHP+pT2Qb6vrN0+4a/Pjh9bsWY6REjDKEvIvjWc34FI+oa
	 KceU+hgHteXReaWroywH795cTsLMaJswfsVnYw8thkWQzw8kXC+JTyOrGhPuNrryOcJ/8
	 wmJHLIr4rGwLnkKFhpm32SUr8CaMyJwr+VLAZCe3ooBpz2gq2LiWQP81gQqB+fnVzedvB
	 UGkibVNNg+GwW/5TKkzEQlvWCoQsOv0i/Sns+F/n9iMhaMvMNSrPSFRUvlt8bhay1FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197310;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2vMFlgvg+zh5FWjRmY5ZMRB4TL7DUJ+cOLbacP5dbrk=;
	b=F+o2hzb7cy3S6it5V+UsoLAVOrnRUlv4ZSQh26zNz1ipQe/CKJxPTVxCqCZRdIK/9V7p
	 EuOHZg2fUz7hpr+4VMEFoUhjow5Vd8qXDNQV7oRJYvm6xe6kc6XgyojO/Ve27E72M82gT
	 WkRkSdp+g4UgC10ZoBBqcfgLgL0Na7IlGV5rTH3Itb3Y8fwiU6l+MRJ7CyJ7UroECYpzr
	 kzgk2CRzOQ26361YUc2o4o88AsFiFGViz+iAc8zWyEbKAgN6sHFHYMy3eVPd183hnWs5Z
	 +ersR3Ei8M3UL/FExGHzoy6WW4SryhqeTXuXUEM5cpmFl3aFvMz2FxlVNeOVlbaHs9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46171606A31F;
	Fri, 25 Dec 2026 11:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46171606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6e77b42c005411f29a56ed5b684f684d-20261225
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:aeaab5f2-21b0-408b-9443-5f5cebbb9efc,IP:0,U
	RL:70,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:70
X-CID-META: VersionHash:7db8b62,CLOUDID:c4fdbeb869314c36e7d01fa58919e9e5,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|136|865|898,TC:nil,Content:0|15|50
	|99,EDM:-3|-100,IP:nil,URL:11|14|99|82|1,File:nil,RT:nil,Bulk:nil,QS:nil,B
	EC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_UPP,TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6e77b42c005411f29a56ed5b684f684d-20261225
X-User: liwang@kylinos.cn
Received: from [10.42.16.85] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liwang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1207494373; Fri, 25 Dec 2026 19:15:03 +0800
Message-ID: <0a3395a9-69de-4d02-953d-a7946e6bc81b@kylinos.cn>
Date: Fri, 25 Dec 2026 19:14:59 +0800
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
Subject: Re: [PATCH v2] virtiofs: wait for pending release requests on
 submount unmount
To: samridh@modal.com, Miklos Szeredi <miklos@szeredi.hu>,
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
Cc: =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Greg Kurz <gkurz@redhat.com>, Zhihao Cheng <chengzhihao1@huawei.com>,
 fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261221-samridh-virtiofs-submount-release-v2-1-9066c8b75b0f@modal.com>
Content-Language: en-GB
From: Li Wang <liwang@kylinos.cn>
In-Reply-To: <20261221-samridh-virtiofs-submount-release-v2-1-9066c8b75b0f@modal.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Samridh,

On 22/12/2026 10:33, Samridh via B4 Relay wrote:
> From: Samridh <samridh@modal.com>
> 
> iput() called from fuse_release_end() can Oops if the super block has
> already been destroyed. Only the last mount of a connection waits for
> its requests before shutdown, so release requests on virtiofs are
> synchronous at close.
> 
> Readahead holds its own reference to the fuse_file, though. If the file
> is closed while readahead is in flight, fuse_readpages_end() drops the
> last reference and an asynchronous release is sent. Nothing waits for
> it when a submount is unmounted. The READ reply can also arrive after
> the unmount and fault.
> 
> Count the release requests holding an inode of each fuse_mount and make
> the unmount of any mount but the last wait for them. Only connections
> with auto_submounts can have such a mount, so only they keep the count.
> 
> I wrote this patch with help from an AI coding assistant (Claude Code),
> then reviewed and tested it.
> 
> Fixes: bf109c64040f ("fuse: implement crossmounts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Samridh <samridh@modal.com>
> ---
> Changes in v2:
> - Count only on auto_submounts connections, so other FUSE mounts do
>   not touch the counter (Sashiko).
> - Link to v1: https://patch.msgid.link/20261218-samridh-virtiofs-submount-release-v1-1-ae2e196b38a3@modal.com
> ---
>  fs/fuse/file.c   | 15 +++++++++++++++
>  fs/fuse/fuse_i.h |  3 +++
>  fs/fuse/inode.c  |  9 +++++++++
>  3 files changed, 27 insertions(+)
> 
> diff --git a/fs/fuse/file.c b/fs/fuse/file.c
> index f20982e2aa37..2917744a1efe 100644
> --- a/fs/fuse/file.c
> +++ b/fs/fuse/file.c
> @@ -94,12 +94,23 @@ static struct fuse_file *fuse_file_get(struct fuse_file *ff)
>  	return ff;
>  }
>  
> +/* Only a submount of an auto_submounts connection waits for these */
> +static struct fuse_mount *fuse_release_mount(struct inode *inode)
> +{
> +	if (!inode || !get_fuse_conn(inode)->auto_submounts)
> +		return NULL;
> +	return get_fuse_mount(inode);
> +}
> +
>  static void fuse_release_end(struct fuse_args *args, int error)
>  {
>  	struct fuse_release_args *ra = container_of(args, typeof(*ra), args);
> +	struct fuse_mount *fm = fuse_release_mount(ra->inode);
>  
>  	iput(ra->inode);
>  	kfree(ra);
> +	if (fm && atomic_dec_and_test(&fm->num_release))
> +		wake_up_var(&fm->num_release);

The wakeup action is only required when a release waiter truly exists, 
as mentioned further down.

>  }
>  
>  static void fuse_file_put(struct fuse_file *ff, bool sync)
> @@ -318,6 +329,7 @@ static void fuse_prepare_release(struct fuse_inode *fi, struct fuse_file *ff,
>  {
>  	struct fuse_conn *fc = ff->fm->fc;
>  	struct fuse_release_args *ra = &ff->args->release_args;
> +	struct fuse_mount *fm;
>  
>  	if (fuse_is_passthrough(ff))
>  		fuse_passthrough_release(ff, fi ? fuse_inode_backing(fi) : NULL);
> @@ -356,6 +368,9 @@ static void fuse_prepare_release(struct fuse_inode *fi, struct fuse_file *ff,
>  	 * synchronous, so we are fine with not doing igrab() here.
>  	 */
>  	ra->inode = sync ? NULL : igrab(&fi->inode);
> +	fm = fuse_release_mount(ra->inode);
> +	if (fm)
> +		atomic_inc(&fm->num_release);

If readahead or writeback still holds ff, RELEASE is deferred past
close. Count that case so a non-last submount unmount can wait. 
A normal close with ff->count == 1 sends RELEASE here should not
be counted. Otherwise, every virtiofs file close will unconditionally 
goes through this atomic variable increment and decrement flow.

For virtiofs, asynchronous completion paths such as readahead and writeback 
should also be modified to call fuse_file_put synchronously.

Thanks,
Li Wang
