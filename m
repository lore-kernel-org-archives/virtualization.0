Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643056;
	b=15Vz/krNkeGumPvqDbPfPzxNH6ze3mgvMR4h8D5jw61fZdQP5VLivB0RdsphsXD2n9mX
	 L4py+ERrm783q2bif/eKatyfZK3HU8Yu79Z+r8kWB4Sis2j3idTDjgd3xTDUeSHrmav5g
	 I7ArmUk+ihHkH4QbYmGx3vOM91NQ+6UWaEVhyHVz2Zwe/2Do/6WL28Q9UG0KRTOLR74p1
	 t2KouIWaHCqOmk2BDzdFqnrV+r4SHwmxkpudbgN7op9hTUGB/WhEwKmEso2oa8jXixsCw
	 TVLPGfUk3zivYGitulw7/IoGMTZsr4r9G3h4gqFh+mZbXJK9Fwkff+liUJ3rklDUEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643056;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sl5BAsLXxVSwaOXBgrsu9ugD9nGyNOGhKfB1DuKIQWE=;
	b=pXklJdEnYtbNQN+PJ/2r3bH6eXz5KLGD+UuqkoqxQMFZ7+iiofoj9qdgDaOdFT2PkBhP
	 0QeE8MLtYhWAe7ScvBn3NDFBvu6y+Fcp5hAHHm9UzQoNHOZMLfruWiC2nzweCZB4qEvBL
	 pgNadEF/b/vOC10nK2sxD+nSEItDhNU0PfZ4qacbG17MaJXE0NLak4jqg31zmyhujQqOf
	 3VeRHEpw3fPKdwbHUyVEzKYR7pTcLnoLckhOUUr+B8X7OUus56rnpgCQq1NaaakIP3bbj
	 OXeboETp0iT85hvIN+alz6eQbM0Yxu5UQ82jk7vbqna6tHlSATsMPqbUUk29fIE87PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGHpXBsV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744E0606A31F;
	Wed, 30 Dec 2026 15:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGHpXBsV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62EC51F000D9;
	Wed, 30 Dec 2026 15:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643056;
	bh=sl5BAsLXxVSwaOXBgrsu9ugD9nGyNOGhKfB1DuKIQWE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fGHpXBsV9EoZ6XzG22/AhHJ7sTPJXNBtDRYbqWosD1A5fHC2otXjHCRd+1/0aci9T
	 JKeehRlTDhVSiDF80hnJl1Wd0c4gcaMQ8Q59ytBkRpjKkD0S3AvRHLTdUP9W7Kavb+
	 m9t7Q2ZghpUwHsDoVcvBxZFOHFq0R/30Q1NDVlfvUzHYx6JSox3FbtbgLPIk+UHHx2
	 W5Za/tbMxlkymgLCUFOqDEaHct+26H/WKmAylCwbnZlL8RwhFNRIQggZq/lvWmGyUH
	 M4KdXSjSrtkyq1Un/lF/nrhPaUWPmi6m3UerEfG4ageS67hHlmR0pfJYwt+k/Zsqyh
	 3AR4lwL/m6o+g==
Subject: Re: [PATCH net] selftests: virtio_net: require a random MAC after
 feature filtering
From: netdev-bot+sashiko@kernel.org
To: harshit.m.mogalapalli@oracle.com
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com,
 xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 jiri@resnulli.us, petrm@nvidia.com, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, linux-kselftest@vger.kernel.org
Date: Wed, 30 Dec 2026 15:04:14 +0000
Message-ID: <179864305487.2435140.2427696058292574455@kernel.org>
In-Reply-To: <20261226200121.1605345-1-harshit.m.mogalapalli@oracle.com>
References: <20261226200121.1605345-1-harshit.m.mogalapalli@oracle.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] f_mac_test() in
  tools/testing/selftests/drivers/net/virtio_net/basic_features.sh…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but f_mac_test()
  in tools/testing/selftests/drivers/net/virtio_net/basic_features.sh…

--

selftests: virtio_net: require a random MAC after feature filtering

This commit makes f_mac_test() require addr_assign_type to be exactly 1
(NET_ADDR_RANDOM) on both interfaces after VIRTIO_NET_F_MAC is filtered out.
The previous check only verified that the value contained no zero, so it also
passed for NET_ADDR_SET (3) and for an unreadable attribute.

> diff --git a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> index cf8cf816ed48c..ec0bbe90b0eff 100755
> --- a/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> +++ b/tools/testing/selftests/drivers/net/virtio_net/basic_features.sh
> @@ -72,10 +72,10 @@ f_mac_test()
>  	virtio_filter_feature_add $h2 $VIRTIO_NET_F_MAC
>  	setup_prepare
>  
> -	grep -q 0 /sys/class/net/$h1/addr_assign_type
> -	check_fail $? "Permanent address assign type for $h1 is set when F_MAC feature is filtered"
> -	grep -q 0 /sys/class/net/$h2/addr_assign_type
> -	check_fail $? "Permanent address assign type for $h2 is set when F_MAC feature is filtered"
> +	grep -qx 1 /sys/class/net/$h1/addr_assign_type
> +	check_err $? "Random address assign type for $h1 is not set when F_MAC feature is filtered"

[Severity: Medium]
Can this check in f_mac_test() fail on hosts where udev applies
MACAddressPolicy=persistent, even though virtio_net behaved correctly?

setup_prepare() rebinds both devices, which registers new netdevs. With
VIRTIO_NET_F_MAC filtered, virtnet_probe() calls eth_hw_addr_random() and
addr_assign_type becomes 1, as the test expects.

If udev then replaces the random MAC with a generated persistent one, the
value is overwritten:

net/core/dev.c:netif_set_mac_address() {
    ...
	dev->addr_assign_type = NET_ADDR_SET;
    ...
}

The grep then reads 3 and the test reports a failure. The old check accepted
both 1 and 3, so this failure would be new. The same applies to the $h2 check
below.

setup_prepare() only calls wait_for_dev(), which polls until the link exists,
so the result could also depend on whether udev runs before the grep.

Another selftest, arp_ndisc_evict_nocarrier.sh, already hints at this policy
when it fails:

        echo "failed; is the system using MACAddressPolicy=persistent ?"

Could the test prevent the userspace override, or report NET_ADDR_SET
separately, for example as a skip? Adding only udevadm settle would not seem
to help, since it would make the value 3 more consistent under this policy.

> +	grep -qx 1 /sys/class/net/$h2/addr_assign_type
> +	check_err $? "Random address assign type for $h2 is not set when F_MAC feature is filtered"

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
the second prerequisite check earlier in f_mac_test() be passing $h2?

tools/testing/selftests/drivers/net/virtio_net/basic_features.sh:f_mac_test()

	virtio_feature_present $h1 $VIRTIO_NET_F_MAC
	if [ $? -ne 0 ]; then
		log_test_skip "$test_name" "Device $h1 is missing feature $VIRTIO_NET_F_MAC."
		return 0
	fi
	virtio_feature_present $h1 $VIRTIO_NET_F_MAC
	if [ $? -ne 0 ]; then
		log_test_skip "$test_name" "Device $h2 is missing feature $VIRTIO_NET_F_MAC."
		return 0
	fi

Both calls pass $h1, while the second skip message names $h2.
virtio_feature_present() only reads device_features for the device it is
given, so support on $h2 is never checked.

If $h1 offers VIRTIO_NET_F_MAC and $h2 does not, virtnet_probe() gives $h2 a
random MAC even without filtering. The test then fails here instead of
skipping:

	grep -q 0 /sys/class/net/$h2/addr_assign_type
	check_err $? "Permanent address assign type for $h2 is not set"

In that setup, the new random address check on $h2 also could not show that
the filter had any effect.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226200121.1605345-1-harshit.m.mogalapalli%40oracle.com
