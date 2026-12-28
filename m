Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424216;
	b=SjX5AUREAb1cKpbHi+F9h7BKj5zk0A2az58NxwQPy/MoBwOBUZH9Dmh2zbvyMrjI1oq3
	 EK3+QDIe7sRIe61hLJc3SQzs66iTVsGvJS51mcYcpYJsm+jXLvD8ukHcBWnXmu6UPwGyV
	 R/nD7WjTELwZR7WopfYofMEtv3B4yCYYZ7a4CiO8DlQp5LBTqt5Y6/nlAtN7cOuHN/daY
	 iwP32WGPIRrU06s5F9NUBBQW/7Cl/qpIrTAWNzobS4igi57foEURX5vggf/E6YF3CFq3W
	 piU/DcPKwX/d1Q8iz5yiTNiVGsWZ6foUEY9mUNbVRxh5avhHJYpRQ7FF6zRU3l9QcmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424216;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QRx/qzCxtGRT8uykNk2//n3Vv/u0e33su6c+o/YZdhM=;
	b=JlJxSvnWX4v2L96/WcTEFDoI9O+BFsCV6t3HOaNnASA0XDiqtoawhaz6jsMF+JU+/NSF
	 otlwDYTHqM3UB/ECf0tZdZrxETzjMu8VApw6Cj5CQMeFa3fwX3OsexfWnLUOFZc4H2bzE
	 wzvtEgadGiUcCpp/oB+eL7yQRQCAx2OntcivzNAeuInhXE1jAvPE1i6T81xHyIiBwrbH6
	 vD+e2XJGKtf/OV2f3gac6TPQGzoqYhLDGAoJU7cDmZBBMtS95GbaFGjNJcQ62rOa1gUww
	 ej32ApiJTWFl3P8CuFvihy5RQyumcU3FvQLsT8xZD55iR+Rv1BobZUwo2d9HvtXXQ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QNjIzaL5;
	arc=none smtp.remote-ip=91.218.175.79
Received: from out-79.mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B0F606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 02:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B0F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QNjIzaL5
X-Envelope-To: virtualization@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=meIQTJIELgHqdeH40EQ58VxAq2b36WW+XRp9yMHjG9I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798424212; v=1; x=1799029012;
 b=QNjIzaL5fyGsO0I51ObLksCz8y/oDo/OEukIGFSrfOaXiFvJQgcCBJNQAmILmqRKY3/3TWA5
 e+JQ7ENwTM92lmVv+Fg+FqMXpZF0qzTkhb7wqjFK5Hkd1FWO1uquE+QzSH2cxNqW/FwUJutp6pX
 umEYYR6cNgAEjcDR637tWy/g=
X-Envelope-To: virtualization@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id d0550110f646811e;
	Mon, 28 Dec 2026 02:16:52 +0000
X-Mizu-Trace-ID: d0550110f646811e
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 10:16:34 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, shuah@kernel.org, petrm@nvidia.com,
	jiri@resnulli.us, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net] selftests: virtio_net: check the second MAC feature
 prerequisite
Message-ID: <azHGgkLas1m8SNlm@fedora>
References: <20261226194441.1603231-1-harshit.m.mogalapalli@oracle.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226194441.1603231-1-harshit.m.mogalapalli@oracle.com>

On Sat, Dec 26, 2026 at 11:44:41AM -0800, Harshit Mogalapalli wrote:
> f_mac_test() checks h1 twice before filtering VIRTIO_NET_F_MAC on
> both interfaces. If h1 supports the feature but h2 does not, the test
> continues instead of reporting the missing prerequisite.
> 
> Check h2 in the second prerequisite check, matching the diagnostic.
> 
> Fixes: ccfaed04db5e ("selftests: virtio_net: add initial tests")
> Signed-off-by: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
> ---
>  .../testing/selftests/drivers/net/virtio_net/basic_features.sh  | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> index cf8cf816ed48..31e3dc7096d9 100755
> --- a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> +++ b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> @@ -53,7 +53,7 @@ f_mac_test()
>  		log_test_skip "$test_name" "Device $h1 is missing feature $VIRTIO_NET_F_MAC."
>  		return 0
>  	fi
> -	virtio_feature_present $h1 $VIRTIO_NET_F_MAC
> +	virtio_feature_present $h2 $VIRTIO_NET_F_MAC
>  	if [ $? -ne 0 ]; then
>  		log_test_skip "$test_name" "Device $h2 is missing feature $VIRTIO_NET_F_MAC."
>  		return 0
> -- 
> 2.55.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
