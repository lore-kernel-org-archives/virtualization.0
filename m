Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581017;
	b=CbzU48v8Uc4VdxNNaal6TYnVptqkKnrwwjEktTCAcOfNqTOTD5Snj83sHpz9Aj+n0lBC
	 k456bqY0X9364DFf2xnpSuDKpbaQ8CKfe+BEFVIZSgzkz1zn2VQEKnWPFwQZ8lhCqUwl4
	 wenNcT773r4zEB8gAblqFozKI9mkw31IPXbXtqGHD3w+k6kZI0ceYLfo/cEXVA88aY7Qq
	 euBBpLBTXjtWUKV+lM9xctR6sppKEzIsICeqFAezXr9LzImeouvxIcxsDmsofrlWecqwo
	 e4T2ma84La+/AEbHvxVEfq56iTBO77RFHbajlWsRwqsigMqaeJtukwgz3tXOflvc32A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581017;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Kk0BW72dOVBmHJAFgWpoJRik1kZkePo36nWJI7D0lAM=;
	b=zyrQYbz/ewDw28NDXCcgx/CWqA4S044IjEwooLq6vrAt+ZUlV/+n/3luw/UNOrwJO4FR
	 Uin5WHKC+sECDmn2qD3JUUb7LOPNtnTIHl18OIbQGHCP9i+odBGtF7jQl6vOjouK8UZnf
	 +HwlXH5xriDhlFQ7qJ+ArCF/VzV9Jq4FDoK3i0eiQwHpkDBTkKyyteZm49+hg7Cyjblbd
	 yvFkvO1Luh6aGieJhSJwQUtpYN0YNgYIIt/0jBcjz1XXISakAApsexZXWm7jW8UoGOUbT
	 I714yHswHzfZrpl/D4zUJp4sG1WoDQBrAYhaL96X+ayww7SKuJsoNizmzeyYdq+UT7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2Q+XwlO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9995D606A32D;
	Fri, 18 Dec 2026 08:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2Q+XwlO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C2B31F000D9;
	Fri, 18 Dec 2026 08:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581017;
	bh=Kk0BW72dOVBmHJAFgWpoJRik1kZkePo36nWJI7D0lAM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Q2Q+XwlO5lNE3/QURmEt5B+Hr2jddvhcq1r9MgE3ujiaspi5larY5ONMU8leowWzZ
	 MXBuOijlV/aRCchExG1kuubsbjJMD8tnYeQUmmN/MGd7c74qldryU7WfJd0ZaTxisO
	 E9WzR1zRTAKuCiz4RZGZE0zIHISICLRwaR3oUt/fAWNLh+YZ1utDi+sj68CUR+zCcr
	 vHB399mRdyQR9LSTkeRUPXAhzQSRMHaJ81IBl7Gigy7SasiDM58b4z7o8/sir48t2k
	 GAiiG9Wy/JhaEAOSw5L1LNMebhPJZ9XY8dWMKHe104RM+y+5SuMCeHa/ss8qhY6p+O
	 oba9t62fYDrfA==
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] rpmb: stop the routing after unregister
From: Sumit Garg <sumit.garg@kernel.org>
To: Haruka Kuze <harukak@zohomail.eu>
Cc: Jens Wiklander <jenswi@kernel.org>, 
 "Michael S . Tsirkin" <mst@redhat.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Sumit Garg <sumit.garg@kernel.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Tomas Winkler <tomas.winkler@sandisk.com>, Ulf Hansson <ulfh@kernel.org>, 
 Harald Mommer <harald.mommer@oss.qualcomm.com>, 
 virtualization@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261030133000.24147-2-harukak@zohomail.eu>
References: <20261030133000.24147-1-harukak@zohomail.eu>
 <20261030133000.24147-2-harukak@zohomail.eu>
Date: Fri, 18 Dec 2026 13:33:24 +0530
Message-Id: <179758100449.13118.8692518813365326203.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=754; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=vOCMR6qo0/Lpp7fdU7flf8lmYZXJrn1FQGUgirxJMoM=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVXpx/qXzrbfEJy9j7PxY+LDiZp7um2q3r9FXn1JeXl
 zlevb2jpaOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAm0uXE8L9m8slmNxO73fqx
 7PoZNz7cC3MXn8azX6vjhrJR3ULHPidGhoULdnNnPFWYJPg9Yfn8qZfm3Tv97Ncx6y9B/zec67C
 +9ZIXAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> OP-TEE has a reference of RPMB device it used. So, it can route
> frames through the device after rpmb_dev_unregister() is called.
> Therefore, the parent device passed to route_frames() can be
> already freed, for example, mmc_blk_remove_rpmb_part() drops the
> last reference after rpmb unregister.
> 
> This patch clears the route_frames when the device is going to
> be removed by getting new rwsem and makes rpmb_route_frames()
> return -ENODEV if the device is gone.
> 
> Fixes: 1e9046e3a154 ("rpmb: add Replay Protected Memory Block (RPMB) subsystem")
> Assisted-by: LLM
> Signed-off-by: Haruka Kuze <harukak@zohomail.eu>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
